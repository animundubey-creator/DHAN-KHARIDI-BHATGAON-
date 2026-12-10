# दैनिक टोकन धान खरीदी ऐप — PWA व Android APK सेटअप पैकेज
**समिति :- भठगॉंव (400043) | जिला मुंगेली (छ.ग.) | खरीफ विपणन वर्ष 2026-27**

इस पैकेज में आपकी अपडेटेड `dhan_kharidi_app.html` फाइल को **मोबाइल PWA ऐप** और **Android APK** में बदलने के लिए पूरा तैयार सेटअप शामिल है।

## पैकेज में शामिल फाइलें
- `www/index.html` — मुख्य धान खरीदी वेब ऐप (PWA मेटा टैग व Service Worker सहित)
- `www/manifest.json` — मोबाइल होम-स्क्रीन इंस्टॉल (PWA) कॉन्फ़िगरेशन
- `www/sw.js` — ऑफलाइन कैशिंग व तेज़ लोडिंग के लिए Service Worker
- `www/icons/icon-192.png` व `icon-512.png` — मोबाइल ऐप आइकन
- `package.json` व `capacitor.config.json` — Capacitor Android APK बिल्ड कॉन्फ़िगरेशन
- `.github/workflows/build-apk.yml` — बिना लैपटॉप के फ्री क्लाउड Android APK बिल्ड (GitHub Actions)
- `build-apk.bat` (Windows) व `build-apk.sh` (Linux/Mac) — एक-क्लिक लोकल APK बिल्ड स्क्रिप्ट
- `android-config/AndroidManifest.permissions.xml` — PDF/Image अपलोड व कैमरा के लिए Android अनुमतियाँ

---

## तरीका 1: सीधे मोबाइल पर PWA ऐप इंस्टॉल करें (सबसे आसान — 2 मिनट)
1. इस ZIP को अनज़िप करें।
2. [Netlify Drop](https://app.netlify.com/drop) (या GitHub Pages) खोलें और केवल **`www`** फोल्डर को ड्रैग-ड्रॉप करें।
3. मिलने वाले `https://...` लिंक को अपने Android मोबाइल के **Chrome ब्राउज़र** में खोलें।
4. Chrome मेन्यू (⋮) → **Add to Home screen / Install app** पर टैप करें। यह फुल-स्क्रीन मोबाइल ऐप की तरह होम स्क्रीन पर आ जाएगा।

---

## तरीका 2: बिना लैपटॉप के फ्री Android APK बनाएं (GitHub Actions — मोबाइल से भी संभव)
1. GitHub पर एक नया रिपॉजिटरी (Repository) बनाएं।
2. इस ZIP की **सारी फाइलें** (`.github/workflows/build-apk.yml` सहित) उस रिपॉजिटरी में अपलोड करें।
3. रिपॉजिटरी के **Actions** टैब में जाएं → **Build Android APK (Bhatgaon Dhan Kharidi)** चुनें → **Run workflow** दबाएं।
4. ~3 मिनट बाद बिल्ड पूरा होने पर नीचे **Artifacts** से **`bhatgaon-dhan-kharidi-debug-apk`** डाउनलोड करें और अपने Android फोन में इंस्टॉल कर लें।

---

## तरीका 3: कंप्यूटर / लैपटॉप पर लोकल APK बिल्ड (Node.js 18+ व Java 17 / Android Studio)
1. टर्मिनल / CMD में इस फोल्डर के अंदर जाएं।
2. Windows पर `build-apk.bat` (या Mac/Linux पर `bash build-apk.sh`) चलाएं।
3. तैयार APK यहाँ मिलेगी:
   `android/app/build/outputs/apk/debug/app-debug.apk`
