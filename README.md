# RELATIONAL / XR — Project Hub
A WebXR project launcher for final presentations at Istanbul Bilgi University. This is not an official Meta application.

## 1. One-time GitHub Pages setup
1. Create a public GitHub repository (for example, `relational-xr`). Extract the ZIP and upload **index.html, app.js, xr.js and config.js** to the repository root. The README and SQL file are optional uploads.
2. Go to Settings → Pages → Build and deployment → Deploy from a branch → main / (root) → Save. Open the HTTPS site. Example format: `https://USERNAME.github.io/relational-xr/` (not a real deployment URL).
3. Open the same address on desktop or in Quest Browser. On desktop, use Add project / Edit to save a name, category, student or team, and published HTTPS URL. On Quest, use the standard browser panel or Enter VR.
4. In local mode, records belong to the current browser. Export/import JSON or use Settings / Sync → Copy share link to transfer a snapshot to another device. Subsequent changes are not automatically synchronized. The share link may be long; use the shared catalog for larger collections.

## 2. Shared catalog (recommended, one-time setup)
This option makes projects added on desktop available on Quest without redeploying GitHub for each project. It requires a Supabase account and internet access. The package is not connected to a live Supabase project.
1. Create a project at https://supabase.com/dashboard. Under Authentication → Users, create an email/password account for yourself. Disable public signups and verify the email address.
2. In SQL Editor, run `supabase-setup.sql` after replacing **both** instances of `ADMIN_EMAIL@example.com` with your real admin email. The SQL permits public reading and updates only by that account. The catalog is public; do not include confidential or sensitive personal information. Student names are optional.
3. Obtain the Project URL and **publishable** (or legacy anon) API key. Never put a secret or service_role key in the client. In the hub, open Settings / Sync, enter the URL and key, connect, and sign in as admin. The five categories are ready, and the student project list is initially empty. If you have existing local records, Publish local list to shared catalog replaces the entire shared list.
4. In Settings / Sync, select Copy share link and send it to Quest Browser. Both devices read the same shared catalog. Alternatively, set the url/key fields in `config.js` during initial deployment so everyone can use the clean hub URL. Admin sign-in is only required on the editing device. The normal panel refreshes every 30 seconds and when the window regains focus; re-enter the immersive menu to refresh it. The system assumes one administrator; simultaneous edits are last-write-wins.

## 3. For students
Publish each application from its own repository using GitHub Pages or another HTTPS hosting service. A `https://github.com/...` URL points to source code, not a running demo. For Vite/React projects, publish the appropriate build output (for example, dist); the base path may need configuration. Send the instructor the working HTTPS URL. Projects open directly in the same tab rather than in an iframe, reducing iframe and WebXR permission issues. Each project must start its own WebXR session; users may need to press Enter VR again inside that project. Use the browser Back button to return to the hub. The hub does not automatically convert desktop projects into VR experiences.

## 4. Using Quest 3
- Open the hosted HTTPS URL in Meta Quest Browser and enable hand tracking in the device settings. The standard 2D panel uses the Quest system pointer, pinch or controller trigger.
- Select Enter VR to open a 3D environment. Choose a category, then browse student projects in a three-column grid with six projects per page. Point and pinch with your hand, or point and press the trigger with a controller. The application uses WebXR select events and targetRaySpace for both input types. It displays a target ray rather than a hand model. Device and browser support is required.
- Selecting a project ends the hub's immersive session and opens its HTTPS URL. Enter VR again inside the project if required. Use Exit or the system back control to leave the hub's immersive menu.
- Three.js 0.170.0 is loaded from the jsDelivr CDN; VR requires internet access. The standard hub panel can load without the CDN.

## 5. Category Edition
The five categories are:
- IND 436 — Relational System; Designing for Extreme Conditions
- ID 452 — Parametric Proto-Twin; Piano Deconstruct; Olfactory Project

Each category starts empty. Add project lets you save multiple student or team projects in a category (up to 500 total). You can edit projects and move them between categories. Empty starter records from the old version are hidden; existing records without a recognized category appear under Other / Unclassified and can be edited. The SQL schema is unchanged. Categories are fixed in the code. Local and shared cloud catalogs are separate; complete the Supabase setup above for synchronization. Physical Quest 3 operation and a live Supabase connection have not been tested.

## 6. English edition
All built-in interface labels, help text, status messages, project editor controls, and immersive menu labels are in English. User-entered project names are not translated. The existing white poster-inspired layout, category structure, and storage keys are retained. If updating an existing hosted hub, replace the four application files once at the same URL; thereafter project edits do not require redeployment when using the shared catalog.
