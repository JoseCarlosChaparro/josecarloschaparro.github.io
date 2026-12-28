# josechaparro.com, personal portfolio website

Source code for my personal portfolio site. Built with HTML, Tailwind CSS, and vanilla JS.

- Live site: [josechaparro.com](https://josechaparro.com)
- Resume PDF: [assets/cv/jose-chaparro-cv.pdf](assets/cv/jose-chaparro-cv.pdf)
- Resume LaTeX source: [docs/cv/cv_chaparro.tex](docs/cv/cv_chaparro.tex)

## Building

Tailwind CSS is compiled ahead of time; the site serves the result from
`assets/css/tailwind.css` (Tailwind CSS 4; `style.css` is bundled into it in
the components layer). After changing classes in `index.html`, `app.js`
or the locale files, rebuild it:

```
npm install
npm run build
```

`npm run build` compiles Tailwind and then stamps a content hash on every
local CSS and JS reference in `index.html` (`assets/css/tailwind.css?v=...`). The host
lets browsers cache files for 10 minutes; without the stamp, a visitor
right after a deploy gets the new HTML with the old CSS and JS. Run it
after any change to `style.css`, `app.js` or the classes in use.

The resume PDF is built from the LaTeX source with `tools/build_cv.sh`
(`latexmk -pdf`). The public build carries no phone number; for a copy to
send directly, `CV_PHONE="+52 ..." tools/build_cv.sh [out_dir]` writes one
with the phone outside this repository. The resume must
stay on one page; `python3 tools/cv_parse_check.py <pdf>` checks that it
extracts cleanly for applicant tracking systems.
