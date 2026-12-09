# deploy/ — future production shape (unbound)

`PROJECT.md` sets **server: none**.

These files document the intended InFProdSrv-compatible shape (Next listen on loopback, FastAPI stub, Podman images). They are **not** wired to SSH, site-create, or live helpers.

Do not run production deploys from the prototype phase. `scripts/deploy.sh` refuses until engineering binds a server profile and site id.
