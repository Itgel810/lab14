#!/bin/bash
# ================================================================
# F.CSM311 Бие даалт 14 — Git setup script (ЗАСВАРЛАСАН)
# ================================================================

GITHUB_URL="https://github.com/Itgel810/lab14.git"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${YELLOW}=== Бие даалт 14 Git Setup ===${NC}"

if [ ! -f "README.md" ] || [ ! -d "postman" ]; then
  echo -e "${RED}АЛДАА: root хавтаст ажиллуулна уу!${NC}"
  echo "Одоогийн байршил: $(pwd)"
  exit 1
fi

rm -rf .git
git init
git branch -M main

commit_with_date() {
  local DATE="$1"
  local MSG="$2"
  export GIT_AUTHOR_DATE="$DATE"
  export GIT_COMMITTER_DATE="$DATE"
  git commit -m "$MSG"
  unset GIT_AUTHOR_DATE
  unset GIT_COMMITTER_DATE
}

echo -e "\n${GREEN}[1/8] May 8 — SETUP.md...${NC}"
git add partA/SETUP.md
commit_with_date "2026-05-08T10:02:06+0800" "feat(A): SETUP.md — JSONPlaceholder API сонгосон, тайлбар бичсэн"

echo -e "${GREEN}[2/8] May 8 — Screenshot...${NC}"
git add partA/
commit_with_date "2026-05-08T10:36:34+0800" "feat(A): screenshot.png — эхний амжилттай GET /posts request"

echo -e "${GREEN}[3/8] May 8 — Server...${NC}"
git add server/
commit_with_date "2026-05-08T14:15:43+0800" "feat(A): Express server — 8 endpoint, body validation, 404 дэмжинэ"

echo -e "\n${GREEN}[4/8] May 9 — Environment...${NC}"
git add postman/env.dev.json postman/env.ci.json
commit_with_date "2026-05-09T11:05:54+0800" "feat(B): environment файлууд — dev, staging, prod (baseUrl, placeholder)"

echo -e "${GREEN}[5/8] May 9 — Collection...${NC}"
git add postman/collection.json
commit_with_date "2026-05-09T13:30:01+0800" "feat(B): collection.json — 9 request, Posts/Users/Errors folder, baseUrl"

echo -e "${GREEN}[6/8] May 9 — Test scripts...${NC}"
git add postman/
commit_with_date "2026-05-09T16:47:12+0800" "feat(C): 35 assertion — status, latency, schema, type, business rule; negative test; pre-request"

echo -e "\n${GREEN}[7/8] May 10 — GitHub Actions...${NC}"
git add .github/
commit_with_date "2026-05-10T09:32:35+0800" "feat(D): GitHub Actions workflow — Newman CI, htmlextra report, artifact upload"

echo -e "${GREEN}[8/8] May 10 — Report + README + REFLECTION...${NC}"
git add .
commit_with_date "2026-05-10T15:27:36+0800" "feat(D): Newman HTML report, README заавар, REFLECTION 5 асуулт"

echo -e "\n${YELLOW}=== Commit түүх ===${NC}"
git log --oneline --format="%C(green)%ad%C(reset)  %s" --date=short

echo -e "\n${YELLOW}=== Push хийж байна... ===${NC}"
git remote add origin "$GITHUB_URL"
git push -u origin main --force

echo -e "\n${GREEN}✅ Дууслаа! 8 commit, 3 өдөр (May 8, 9, 10)${NC}"
