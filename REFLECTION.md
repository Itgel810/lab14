# REFLECTION.md — Эргэцүүлэл

## 1. Аль assertion хамгийн их үнэ цэнэтэй санагдсан вэ? Яагаад?

Хамгийн их үнэ цэнэтэй assertion бол **бизнес дүрмийн тест** — тухайлбал email-ийн формат шалгасан `pm.expect(d.email).to.match(/@/)` тест юм.

Status code шалгах нь зайлшгүй шаардлагатай боловч API "200 OK" буцаасан ч буруу өгөгдөл агуулсан байж болно. Жишээ нь, email талбар байгаа ч "@" тэмдэгт агуулаагүй бол хэрэглэгчийн систем ажиллахгүй болох эрсдэлтэй. Schema болон property тест мөн чухал, гэхдээ тэдгээр нь зөвхөн бүтцийг шалгадаг — утгын зөв байдлыг шалгадаггүй.

Бизнес дүрмийн тест нь "API contract"-ын хамгийн гүнзгий давхаргыг баталгаажуулдаг: өгөгдөл зөв форматтай, утга нь системийн бизнес логиктой нийцэж байгааг нотолдог. Энэ нь unit test-ийн боломжгүй, integration test-ийн давуу тал юм.

---

## 2. Negative test-ийнхээ жишээг дэлгэрэнгүй тайлбарла

Энэ collection-д `GET /posts/999999` хүсэлт илгээж **404 Not Found** буцаахыг шалгасан negative test байдаг.

**Яагаад энэ тест чухал вэ?**

"Happy path"-ийн тест зөвхөн зөв оролттой API зөв ажиллаж байгааг баталгаажуулдаг. Гэхдээ бодит ертөнцөд хэрэглэгчид буруу ID оруулдаг, устгасан нийтлэл хайдаг, хандах эрхгүй нөөцийг дуудах гэдэг. Хэрэв API эдгээр нөхцөлд буруу status (жишээ нь: 200 хоосон body-тай) буцаавал frontend нь "нийтлэл олдсонгүй" гэх мэссэж харуулахын оронд хоосон хуудас гарч болно.

**Энэ тест яг ямар алдааг олдог вэ?**

- API 404 оронд 200 буцаасан бол → алдааны зохицуулалт ажиллахгүй байна
- API 500 Internal Server Error буцаасан бол → серверийн дотоод алдаа байхыг илрүүлнэ
- Response time хэт удаан бол → "байхгүй нөөц" хайлт нь дatabase-д full scan хийж байж магадгүй

Negative test нь API-ийн "алдааны зам"-ыг contract болгон баталгаажуулдаг — энэ бол тестийн пирамидын integration давхаргын хамгийн чухал ажлуудын нэг.

---

## 3. Postman дотор амжилттай ажиллаж байсан тест Newman-д орвол fail болох уу?

Тийм, ийм тохиолдол гарч болдог. Хамгийн нийтлэг шалтгаанууд:

**Environment хувьсагч дутуу:** Postman UI-д `{{baseUrl}}` автоматаар тохируулагдсан байдаг ч Newman-д `-e env.json` флаг оруулахгүй бол хувьсагчид `undefined` болж URL нь `{{baseUrl}}/posts` хэлбэрт үлддэг — энэ нь HTTP алдаа үүсгэдэг.

**Дараалал (order) асуудал:** Postman UI-д request-уудыг гараар ажиллуулж болно, Newman харин collection-ийн дарааллыг дагадаг. Chain хийсэн request-д өмнөх request амжилттай болж хувьсагч тохируулсан байх ёстой — дараалал буруу бол `pm.environment.get('postId')` нь `undefined` буцааж тест fail болдог.

**SSL болон network орчин:** CI runner дотор SSL certificate verification бүтэлгүйтэх, API rate limit-д орох зэрэг орчноос хамаарсан асуудал гарч болдог.

Тиймээс Newman-г CI-д push хийхээс өмнө заавал локалд амжилттай ажиллуулсан байх зарчим чухал.

---

## 4. Token болон secret-ыг хэрхэн зохицуулсан вэ?

JSONPlaceholder нь auth шаардаагүй тул энэ collection-д бодит token байхгүй. Гэвч token-той API-д зориулсан зохистой дэг журмыг дараах байдлаар хэрэгжүүлсэн:

**env.dev.json болон env.ci.json-д:**
```json
{
  "key": "apiToken",
  "value": "REPLACE_THIS_WITH_REAL_TOKEN",
  "type": "secret"
}
```

Бодит token-г файлд хэзээ ч бичихгүй — placeholder ашигладаг. README-д "REPLACE_THIS_WITH_REAL_TOKEN" гэж тэмдэглэж, хэрэглэгч өөрөө тохируулахыг заасан.

**GitHub Actions-д:** Secret token хэрэгтэй бол `GitHub Secrets`-т (`Settings → Secrets`) нэмж, workflow-д `${{ secrets.API_TOKEN }}` хэлбэрээр дуудна. Ингэснээр token нь log-д харагдахгүй, repository-д хадгалагдахгүй.

**Хамгийн чухал зарчим:** `.gitignore`-д `env.dev.json`-г оруулах (хэрэв бодит token агуулсан бол), эсвэл placeholder-г орлуулах CI step нэмэх.

---

## 5. API өөрчлөгдвөл collection-ийн аль хэсэг хамгийн их эвдрэх вэ?

**Хамгийн эмзэг газар: schema болон property assertion-ууд**

Хэрэв JSONPlaceholder `title` талбарыг `headline` болгон өөрчилвөл `pm.expect(d).to.have.property('title')` гэсэн бүх тест нэгэн зэрэг fail болно. Энэ нь "breaking change" бөгөөд хамгийн олон тестийг унагаддаг.

**Дараагийн эмзэг газар: chain request-ууд**

`GET /posts` → `postId` хувьсагч → `GET /posts/{{postId}}` гэсэн chain-д эхний request-ийн response бүтэц өөрчлөгдвөл (жишээ нь: `id` → `postId`) chain бүхэлдээ эвдэрнэ.

**Бууруулах арга:**

1. **Schema validation library:** `ajv` эсвэл Postman-ы JSON Schema validation ашиглан бүтцийг нэг газраас тодорхойлж, олон request ашиглах.
2. **Environment-д default утга:** Chain fail болвол дараагийн request-ийн pre-request script-д fallback утга тохируулах.
3. **Versioned collection:** API-ийн version өөрчлөгдөх бүрт collection-д тус version-ийн folder үүсгэж хуучин тестийг хадгалах.
4. **Contract testing:** Pact зэрэг хэрэгсэл ашиглан API provider-consumer contract-ыг тусдаа тодорхойлж, collection-г нэмэлт schema-д найдуулахгүй байх.

Товчхондоо: хамгийн эмзэг газар бол "signature" болсон талбаруудын нэр, тип, утгын хязгаар — эдгээрийг нэг assertion file-д централчилвал "эмзэг газар"-ын тоог эрс багасгана.
