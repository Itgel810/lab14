# F.CSM311 — Бие даалт 14: API Testing with Postman + Newman

## Тойм

**JSONPlaceholder** нээлттэй API-г ашиглан Postman collection бичиж, Newman CLI-р ажиллуулсан. GitHub Actions-р CI pipeline бүтээсэн.

- **API:** https://jsonplaceholder.typicode.com
- **Request тоо:** 9 (6 төрөл бүрт ≥ 1)
- **Тест assertion:** 30+
- **CI:** GitHub Actions (Newman + htmlextra)

---

## Repo бүтэц

```
bie-daalt-14/
├── .github/
│   └── workflows/
│       └── api-tests.yml     # GitHub Actions CI
├── partA/
│   ├── SETUP.md              # API сонголт, тайлбар
│   └── screenshot.png        # Эхний амжилттай request
├── postman/
│   ├── collection.json       # 9 request (folder-р бүлэглэсэн)
│   ├── env.dev.json          # Dev environment
│   └── env.ci.json           # CI environment
├── reports/
│   └── api.html              # Newman HTML тайлан
├── README.md
└── REFLECTION.md
```

---

## Локалд ажиллуулах

### Урьдчилсан шаардлага

- [Node.js](https://nodejs.org) v18+
- [Newman](https://www.npmjs.com/package/newman)

### Суулгах

```bash
npm install -g newman newman-reporter-htmlextra
```

### Collection ажиллуулах

```bash
# Энгийн ажиллуулалт (CLI output)
newman run postman/collection.json -e postman/env.dev.json

# HTML тайлантай
newman run postman/collection.json \
  -e postman/env.dev.json \
  --reporters cli,htmlextra \
  --reporter-htmlextra-export reports/api.html
```

### Тайлан харах

```bash
# HTML тайланг браузерт нээх
open reports/api.html       # macOS
xdg-open reports/api.html  # Linux
```

---

## Postman-д import хийх

1. Postman Desktop нээх
2. **Import** → `postman/collection.json` оруулах
3. **Import** → `postman/env.dev.json` оруулах
4. Environment-г **dev** руу сонгох
5. Collection ажиллуулах

---

## Environment хувьсагчид

| Хувьсагч | Тайлбар | Жишээ утга |
|----------|---------|------------|
| `baseUrl` | API-ийн үндсэн URL | `https://jsonplaceholder.typicode.com` |
| `postId` | Chain: нийтлэлийн id | `1` (автомат тохируулагддаг) |
| `userId` | Chain: хэрэглэгчийн id | `1` (автомат тохируулагддаг) |
| `randomTitle` | Pre-request: санамсаргүй гарчиг | автомат |
| `apiToken` | API token (хэрэгтэй бол) | `REPLACE_THIS_WITH_REAL_TOKEN` |

> **Анхааруулга:** `apiToken`-г `.env` файлд хадгалж, git-д commit хийхгүй байна.

---

## CI/CD

GitHub Actions автоматаар:
1. Push/PR болгонд Newman ажиллуулна
2. JUnit XML болон HTML тайлан үүсгэнэ
3. Тайланг artifact болгон хадгална (30 хоног)

Actions tab → сүүлийн run → Artifacts → `api-test-report`
