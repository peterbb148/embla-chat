import Foundation

/// The signed app bundle is the catalog of revisions supported by this runtime.
public struct ModelReleases: Sendable {
    public let previous: ModelManifest
    public let latest: ModelManifest
    public let candidate: ModelRepository
    private let root: URL
    private let downloader: any AssetDownloading

    public init(root: URL, previous: ModelManifest, latest: ModelManifest,
                downloader: any AssetDownloading) {
        self.root = root
        self.previous = previous
        self.latest = latest
        self.downloader = downloader
        candidate = ModelRepository(root: root.appendingPathComponent("updates"),
                                    manifest: latest, downloader: downloader)
    }

    private func directory(_ manifest: ModelManifest) -> URL {
        root.appendingPathComponent(manifest.revision, isDirectory: true)
    }

    public var retainsPrevious: Bool {
        FileManager.default.fileExists(atPath: directory(previous).path)
    }

    /// Publishing the verified directory is also the durable activation transaction.
    public var selected: ModelManifest {
        if FileManager.default.fileExists(atPath: directory(latest).path) { return latest }
        return retainsPrevious ? previous : latest
    }

    public func repository(for manifest: ModelManifest) -> ModelRepository {
        ModelRepository(root: root, manifest: manifest, downloader: downloader)
    }

    public func activate(validate: @Sendable (ModelRepository) async throws -> Void) async throws -> URL {
        guard let source = try await candidate.installedDirectory() else {
            throw ModelStorageError.invalidManifest
        }
        try await validate(candidate)
        try Task.checkCancellation()
        let destination = directory(latest)
        try FileManager.default.moveItem(at: source, to: destination)
        return destination
    }

    public func removePrevious() async throws {
        guard retainsPrevious else { return }
        guard try await repository(for: latest).installedDirectory() != nil else {
            throw InferenceError.modelNotDownloaded
        }
        try Task.checkCancellation()
        try FileManager.default.removeItem(at: directory(previous))
    }
}
