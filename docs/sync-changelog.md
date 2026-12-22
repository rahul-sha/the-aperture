# Sync release notes

What changed in the photo sync (the container `ghcr.io/rahul-sha/the-aperture-sync` that runs on the NAS). The site itself is not listed here.

When a change to the sync is ready, add a new section at the top with a higher version number: raise the last number for a fix, the middle one for something new, and the first for a change that needs the Dockhand stack edited. After the merge, GitHub builds the image, tags it with that number, and publishes these notes as a release. Dockhand's release notes icon opens that release.

## 1.1.4 (2026-12-22)

- Rebuilt on the newest Node.js 24 and Debian 13 base, with their latest security fixes. Nothing about the sync itself changed. In Dockhand, run "Pull + recreate" as usual.
- Updates to the website's packages (such as a Next.js update) no longer rebuild this image. Changes to the `scripts` and `content` folders still do, because the image copies them. Before this, the website updates on 7th and 21st Dec each published a new image with no release note.

## 1.1.3 (2026-12-06)

- The container now starts from Node.js 24 on Debian 13 ("trixie"), instead of Node.js 22 on Debian 12 ("bookworm"). Both are long-term supported; the newer pair gets security fixes for longer.
- Two updates merged close together no longer make GitHub report a failed build (both tried to publish the same release notes at once).
- Nothing about the sync itself changed. In Dockhand, run "Pull + recreate" as usual.

## 1.1.2 (2026-12-06)

- Updated the image tools the sync uses (sharp 0.35.6 and the R2 upload library 3.1185.0) to their latest releases.
- Nothing about the sync itself changed: same albums, same settings, same photos. In Dockhand, run "Pull + recreate" as usual.

## 1.1.1 (2026-11-27)

- The sync now runs as a limited user ("node") instead of root, so it has fewer powers inside its container.
- On its first run, it hands its saved memory folder (the `sync-state` volume) over to that user. Nothing to do in Dockhand beyond the usual "Pull + recreate".
- Dockhand's Security tab may still say root: the container starts as root for a moment to fix that folder, then the sync itself runs as "node" (the Processes tab shows this).

## 1.1.0 (2026-11-27)

- Dockhand's release notes icon now opens these notes instead of a missing GitHub page.
- Each image is labelled with where it comes from, its version, and the code it was built from.
- Images are now tagged with their version number (for example `1.1.0`) as well as `latest`.
- Nothing about the sync itself changed: same albums, same settings, same photos.

## 1.0.0 (2026-11-26)

The first numbered version, covering everything since the sync began on 27 October 2026.

- Copies the photos in your "Portfolio - ..." Immich albums to Cloudflare R2 as web-sized versions, with all location and camera data removed.
- Gives untitled photos a "City, Month Year" title, and shows only a place name, never exact GPS.
- Uploads a photo into every section it belongs to, and removes photos you take out of an album.
- Explains an empty album instead of crashing, and works with newer Immich versions that list album photos differently.
- Runs once and stops, as a small container with only what the sync needs, and Debian's latest security updates applied when it is built.
