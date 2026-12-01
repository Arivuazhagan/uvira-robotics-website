# UVIRA Robotics website

A one-page shop and services site for UVIRA Robotics, Coimbatore. It sells drone frames, propellers, FPV launch stands and robo race kits, and takes quotes for combat robots, CNC machining, laser cutting and 3D printing. Orders and quotes go to WhatsApp (+91 96293 96144).

## Files

- `index.html`: the website. Upload it together with the `img/` folder.
- `img/`: product and build photos.
- `uvira-robotics.html`: the same page without the `<html>/<head>/<body>` wrapper, used for the Claude preview. Edit this one, then rebuild `index.html`, or edit `index.html` directly and keep the two in step.

## Change prices or products

Open `index.html` and find the `EDIT HERE` block near the bottom:

- `WHATSAPP`: the number orders go to.
- `PRODUCTS`: name, category, specs and `price` in rupees. Set `price: null` to show "price on request".
- `SERVICES`: the service cards.

Add a photo to a product with `img:"img/your-photo.jpg"`.

## Put it online

Any static host works, for example GitHub Pages (Settings → Pages → Deploy from branch `main`, folder `/`). Then point uvirarobotics.com at it.
