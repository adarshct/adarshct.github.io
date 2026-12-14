# Adarsh C — Flutter Developer Portfolio

Portfolio website for **Adarsh C**, built with Flutter Web using a dark developer theme and automated GitHub Pages deployment.

- **Live URL**: `https://adarshct.github.io/`
- **GitHub**: `https://github.com/adarshct`
- **LinkedIn**: `https://www.linkedin.com/in/adarshc08`

## Publish to GitHub Pages

1. Create a public GitHub repository named `adarshct.github.io` under `@adarshct`.
2. Push this project's `main` branch to `origin`:
   ```bash
   git push -u origin main
   ```
3. In the GitHub repository go to **Settings → Pages → Build and deployment → Source** and select **GitHub Actions**.
4. The workflow in `.github/workflows/deploy.yml` builds `flutter build web --release --base-href /` and deploys automatically to `https://adarshct.github.io/`.

## Local Development

```bash
flutter pub get
flutter run -d chrome
```
