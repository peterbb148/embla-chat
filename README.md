<p align="center">
  <img src="docs/branding/embla-leaf-source.png" alt="Embla Chat leaf icon" width="96">
</p>

# Embla Chat

Local-first AI chat for iPhone, powered by [Embla](https://github.com/sevren-ai/embla-metal)
and Apple's Metal framework.

Run conversations on your device, organize them into Projects, and choose whether to sync
saved chats through iCloud Drive. Model inference runs locally after the model is downloaded.

## Features

- A conversational interface with streaming responses, Markdown, code blocks and copying.
- Saved chat history, a sidebar and separate drafts for each conversation.
- Projects with editable memory that you explicitly save from a chat.
- Automatic context compaction, a usage indicator and manual compaction controls.
- Configurable quick-action bubbles for prompts and skills, with optional immediate sending.
- Portable Agent Skills and automatic calls to registered, enabled MCP tools.
- Verified model downloads and explicit upgrades in Settings.
- Optional iCloud Drive synchronization, off by default.
- Offline privacy mode with a network gate, full-screen green outline and locally cached synced actions and skills.

## Getting started

You need a Mac with full Xcode to build the app. See the [development guide](docs/development.md)
for supported toolchains, locked dependencies and simulator testing, and the
[device guide](docs/device-validation.md#install) for signing and installation.

```sh
git clone https://github.com/peterbb148/embla-chat.git
cd embla-chat
open EmblaChat.xcodeproj
```

Select the **EmblaChat** scheme and your destination in Xcode. For local inference, build
for a supported physical iPhone and download the model from the app's Settings. The
[model storage guide](docs/model-storage.md) explains download size, verification and retry.
Simulator UI checks do not establish model-inference support; see the linked validation
records before relying on a particular device or configuration.

## Updating the model

Open **Chat history → Settings → Model**. Existing Embla 1.0 installations can download
the 5.28 GB Embla 1.1 update while continuing to chat. Once the files are verified,
choose **Activate Embla 1.1**. The app waits for an idle engine and checks that the new
model loads before switching. Previous chats and drafts remain in the chat library.
Use **Remove Embla 1.0 files** after activation to reclaim 5.62 GB. Cleanup verifies all installed
1.1 files again before deleting 1.0. Fresh installations
download 1.1 directly.

The signed app bundles the list of supported releases and their SHA-256 hashes. Downloading
requires network access to Hugging Face. Activation and inference run locally. A stopped
or failed download can be retried from Settings and starts over. The two releases share
the same tokenizer and 262,144-token context. [Model card and license](https://huggingface.co/sevren-ai/Embla1-1-4bit/tree/02539e5c056212ef570d76fc4bd8edb940e235e7)

## Privacy and storage

Conversations and drafts are saved locally. Enabling iCloud is an explicit choice and
applies to saved chats, project memory, Skills, Actions and shared settings. MCP API keys
in shared settings are readable by anyone with access to the selected folder. Drafts and
model files stay on the device.
Turning synchronization off keeps existing cloud files. Project memory is saved explicitly
rather than extracted automatically from your chats.

See [persistence](docs/chat-persistence.md) and [storage layout](docs/storage-layout.md) for
consent, file formats, conflicts and configuration folders. [Shared settings](docs/settings-sync.md)
explains configuration/key migration and the local profile used while iCloud is Off. Quick actions are documented
[here](docs/quick-actions.md). [Skills and MCP](docs/skills-and-tools.md) explains tool
authorization, supported protocols and network destinations; remote tools require connectivity.
[Offline privacy mode](docs/offline-privacy.md) explains the enforced network boundary and
the limits of controlling system-managed iCloud transfers.

## Architecture and documentation

The app uses SwiftUI, shared Swift packages for inference and presentation, and a pinned
Embla Metal runtime. There is no remote inference service in the application path.

- [Development and testing](docs/development.md)
- [Inference API](docs/inference-api.md) and [runtime integration](docs/runtime-integration.md)
- [Context management](docs/context-compaction.md) and [context usage](docs/context-usage.md)
- [Chat history](docs/chat-history.md) and [Projects](docs/projects.md)
- [Skills and MCP tools](docs/skills-and-tools.md)
- [Validation records](docs/validation.md)
- [Branding and the name Embla](docs/branding/README.md)

Tested revisions, platform limitations and measurements belong in the validation records.
Planned work and bug reports are tracked in [GitHub Issues](https://github.com/peterbb148/embla-chat/issues).

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for the development and pull-request workflow.
Report vulnerabilities using the guidance in [SECURITY.md](SECURITY.md).

## License

Embla Chat's original code is licensed under the [MIT License](LICENSE). Upstream runtime
and model licenses remain separate; notices are retained in [third-party](third-party).
The pinned Yams YAML parser has its [MIT notice](Sources/EmblaCore/Resources/Yams-LICENSE)
in the shared resource bundle.
Model weights are downloaded separately and are not bundled in this repository.
