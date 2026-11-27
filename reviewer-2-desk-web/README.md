# Reviewer 2 Desk

Got your reviews back? Paste the decision letter and work through it in four steps:

1. **Paste.** The letter is split into numbered comments (R1.1, R2.3, …).
2. **First read.** A notes box for how you feel. It is never exported. Then a light 24-hour wait before step 3, which you can skip.
3. **Triage.** A three-column table: the comment, the concern under it, and your plan. Each comment is marked as a real problem, a preference or a misreading. A shared "signal" marks two reviewers raising the same concern, and those go first.
4. **Letter.** Agree, partly agree, disagree or clarify templates, plus tone flags. Copy the letter or save it as .md or .txt, the table as .csv, or a project file.

**Privacy.** Everything stays in your own browser, on your device. This website copy has no AI and sends your text nowhere. Once loaded, it also works offline.

The steps follow Wang, X. (2026). *Making Reviewer 2 your thought partner.* Teachers College Record. This is a companion to the DR COKY video *The Trial of Reviewer 2*.

---

## Files

| File | What it is |
|---|---|
| `index.html` | The app. It is built from `../reviewer-2-desk.html`, so don't edit it by hand. |
| `manifest.webmanifest` | The app name, colours and icons, so it can be installed. |
| `sw.js` | The service worker, which makes the app work offline. |
| `icons/` | App icons (192, 512, maskable 512, Apple 180, favicon 32). |
| `.nojekyll` | Tells GitHub Pages to serve the files as they are. |
| `build.ps1` | Rebuilds `index.html` from the Claude version of the page. |

## Put it on GitHub Pages

1. Create a new repository on GitHub, for example `reviewer-2-desk`, and make it public.
2. Upload everything in this folder to the root of the repository: `index.html`, `manifest.webmanifest`, `sw.js`, `.nojekyll`, `icons/` and `README.md`. `build.ps1` is optional.
3. In the repository, go to **Settings → Pages**. Under **Build and deployment**, choose **Deploy from a branch**, branch `main`, folder `/ (root)`, and click **Save**.
4. After a minute or two the app is live at `https://<your-username>.github.io/reviewer-2-desk/`.

Every path in the app is relative, so it works from that sub-folder address with no changes.

## Install it as an app

These steps need the https address from GitHub Pages. Install does not work from a file opened on your computer.

- **Android (Chrome, Edge, Samsung Internet):** tap **Install the app** in the header, or use the browser menu → *Install app* / *Add to Home screen*.
- **Windows, Mac or Linux (Chrome, Edge):** click **Install the app** in the header, or the install icon in the address bar.
- **iPhone and iPad (Safari):** tap **Share → Add to Home Screen**. Apple doesn't let websites show an install button, so the app's button only shows this tip.
- **Mac Safari 17 or later:** **File → Add to Dock**.
- **Firefox on a computer:** Firefox doesn't install web apps. The site still works as a normal page.

## Updating the app

1. Edit `../reviewer-2-desk.html`. This is also the file published in Claude.
2. Run `build.ps1` to rebuild `index.html`.
3. Change `VERSION` in `sw.js` (for example to today's date). Installed copies then fetch the new version the next time they open online.
4. Upload `index.html` and `sw.js` again.

## Good to know

- The work is saved in `localStorage` under the key `r2desk.v1`. Browsers keep it per website address. If you host other pages on the same `<username>.github.io` site, they share that storage. Only this app reads its own key, but a separate site would keep the two apart completely.
- Clearing the browser's site data deletes the work. Encourage users to keep a backup with **Save project** in step 4.
- The version inside Claude (claude.ai) has optional ✦ buttons that ask Claude to translate comments or check the tone of a reply. Those buttons don't appear on the website copy.
