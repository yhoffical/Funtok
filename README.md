# Yelta 1.0.1 beta

Yelta is an iOS/iPadOS companion launcher for the official Roblox app. It provides quick links to launch Roblox and open Roblox's official Discover, Avatar, and Home pages.

## Build an IPA with GitHub Actions
1. Upload the contents of this folder to a GitHub repository.
2. Open the **Actions** tab.
3. Run **Build Yelta IPA** (or push to `main`).
4. Download the `Yelta-1.0.1-beta-ipa` artifact from the workflow run.

The workflow builds an **unsigned** IPA. Use your own permitted signing workflow/provider to install it. Yelta does not include Roblox, access Roblox credentials, modify Roblox, or inject/execute scripts. Roblox gameplay and account functions remain in the official Roblox app/site.
