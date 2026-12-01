# UVIRA Robotics website

A one-page shop and services site for UVIRA Robotics, Coimbatore. It sells drone frames, propellers, FPV launch stands and robo race kits, and takes quotes for combat robots, CNC machining, laser cutting and 3D printing. Orders and quotes go to WhatsApp (+91 96293 96144).

## Files

- `uvira-robotics.html`: **the file you edit.**
- `index.html`: the built website. Don't edit it; run `tools/build.ps1`.
- `img/`: product and build photos, all 1200 × 900 on white.
- `tools/build.ps1`: builds `index.html` from `uvira-robotics.html`.
- `tools/fit-photo.ps1`: makes any photo fit the site.

## Add or change a product

1. Photo: `powershell -File tools\fit-photo.ps1 -Source "D:\path\render.png" -Name my-product`
   (add `-NoTrim` for real photos with a table or wall behind).
2. In `uvira-robotics.html`, find the `EDIT HERE` block and edit `PRODUCTS`
   (name, category, price, card points, `desc`, `spec` table, `img` / `gallery`).
   Categories are in `GROUPS` (main row) and `SUBS` (second row under Drone / Multirotor).
3. `powershell -File tools\build.ps1`
4. Commit and push.

## Going live

uvirarobotics.com is served by Vercel. Pushing here does not change the live site until this repo is imported into Vercel and the domain is moved to that project (Vercel → Add New → Project → import this repo → Deploy → Settings → Domains).
