# Releasing this fork

Push a new `v*` tag (for example `v2.6.4`) on a commit containing
`.github/workflows/release.yml`. GitHub Actions packages that tagged revision and
publishes a GitHub Release with `bob74_ipl.tar.gz`. Lua and streamed assets need
no compilation. The archive contains a single `bob74_ipl/` resource directory,
including `fxmanifest.lua`, scripts and streamed files.

The same packaging and byte-for-byte Git verification run on pull requests and
pushes to `master`, without publishing a release. Only tag pushes can publish;
the workflow uses `GITHUB_TOKEN`, so no extra secret is required. Download the
`release-archive` Actions artifact to inspect a PR's candidate archive.

Docker expects the asset name `bob74_ipl.tar.gz` and resolves `bob74_ipl:latest`
from published, non-prerelease releases in its selected channel. A new release
is picked up by the next Docker image build, not by already-running containers.
Coordinate Shelter releases with the matching mapping and bcl-core versions.

For paired releases use the same revision for both editions. The archive
contains Legacy assets in `stream` and their converted counterparts in
`stream_enhanced`. When an `enhanced-*` tag is needed, point it to the same
commit as the Legacy tag. The workflow packages the checked-in streams.
Rebuild and validate the Legacy mapping cache against the final archive.

## Shared ZOMBURG profile

Both clients run the same explicit startup list in `client.lua`. Preserve its
build gates and order. Keep all module definitions and exports in the manifest.
Only load the parts actually used by the city, docks and social spaces.

- Shelter uses DoomsdayFacility. DevWorldService still targets the original
  Gunrunning bunker. Keep both, including the Facility registration wait.
- Keep Simeon and its fix, Pillbox, the two gun clubs, the Davis house,
  Vanilla Unicorn and the dock ship. Preserve world cleanup, the exterior
  barriers, collision fixes and street IPLs separately from room decoration.
- CEO garages, offices, apartments, biker businesses, carriers, yachts and
  mansion interiors have no automatic setup. Keep the generic mansion shell
  until its replacement is active. Check other startup threads for duplicate
  requests when removing a default (for example Bahama Mamas in gtav/base.lua).
- Keep both Sandy collision overrides out of both streams. Retain the two
  YTYP dependencies used by custom maps and the paired port and factory fixes.

Validate both clients after any change, including cold join, both Shelter floors,
DevWorld spawn, city entrances, roofs, dock routes, reconnect and rollback.
Regenerate the b3889 cache against the final dependency hash.

Existing tags (including the manually published `v2.6.3`) are not retroactively
processed when this workflow is merged. Use a new version tag after merging.
Retry a failed tag run from Actions; the release action updates the release and
its named asset on rerun. Do not move published tags to different commits.
