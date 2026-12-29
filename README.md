# Yugal Limbu — Security Portfolio

[![CI/CD](https://github.com/Yugal99/portfolio/actions/workflows/ci.yml/badge.svg)](https://github.com/Yugal99/portfolio/actions/workflows/ci.yml)

My personal portfolio: a terminal-style, single-page site covering my skills, projects, write-ups, resume and certificates.

**Live site:** https://yugallimbu.com

## What's on it

- **whoami** — short bio, photo, resume download, GitHub and LinkedIn
- **skills** — security tools, security practice, programming, systems and cloud
- **projects** — CyberShield SOC, home security lab, Achilles, portscan
- **writeups** — blog posts (in progress)
- **resume** — experience and education
- **certs** — completed and in-progress certifications

## Tech

| Part | What it uses |
| --- | --- |
| Site | Plain HTML, CSS and JavaScript in one file. No framework, no build step. |
| Container | nginx (Alpine) serving the static files |
| CI/CD | GitHub Actions |
| Hosting | GitHub Pages, custom domain with DNS on Cloudflare |

All of the page content lives in one `PROFILE` object near the bottom of `index.html`, so updating the site means editing that object.

## Run it locally

Open `index.html` in a browser, or run it in Docker:

```bash
docker build -t portfolio .
docker run -d -p 8080:80 portfolio
```

Then open http://localhost:8080.

## CI/CD pipeline

Every push to `main` runs [`.github/workflows/ci.yml`](.github/workflows/ci.yml):

1. **Build** the Docker image.
2. **Test** the running container: the home page loads, the resume is served as a PDF, the photo is served as an image, the write-up loads, and no page contains unfinished TODO markers.
3. **Deploy** to GitHub Pages, using the exact files taken out of the tested image.

If a test fails, nothing is deployed and the live site stays as it was. Pull requests run the build and tests only.

## Files

```
index.html               the main page
writeups/                blog posts, one HTML page each
Yugal_photo.jpg          profile photo
Yugal_Limbu_Resume.pdf   resume served by the download button
Dockerfile               nginx container for the site
.github/workflows/ci.yml build, test and deploy pipeline
```

## Contact

- GitHub: [Yugal99](https://github.com/Yugal99)
- LinkedIn: [yugal-limbu](https://www.linkedin.com/in/yugal-limbu-74615b204)
