# А хэсэг — Setup

## Сонгосон API: JSONPlaceholder

### API тайлбар
**JSONPlaceholder** нь нээлттэй, үнэгүй REST API бөгөөд хуурамч (fake) өгөгдөл буцаадаг. Frontend болон API testing-д зориулсан online mock REST сервер юм.

- **Вэбсайт:** https://jsonplaceholder.typicode.com
- **Баримт бичиг:** https://jsonplaceholder.typicode.com/guide/

### Үндсэн мэдээлэл

| Шинж | Утга |
|------|------|
| Base URL | `https://jsonplaceholder.typicode.com` |
| Authentication | Шаардахгүй (public API) |
| Rate Limit | Тодорхойгүй, практикт хязгааргүй |
| Формат | JSON |
| HTTPS | Тийм |

### Дэмжигддэг endpoint-ууд

| Endpoint | Аргачлал | Тайлбар |
|----------|----------|---------|
| `/posts` | GET, POST | Нийтлэлийн жагсаалт / шинэ нийтлэл үүсгэх |
| `/posts/{id}` | GET, PUT, PATCH, DELETE | Тухайн нийтлэл |
| `/users` | GET | Хэрэглэгчийн жагсаалт |
| `/users/{id}` | GET | Тухайн хэрэглэгч |
| `/comments?postId={id}` | GET | Нийтлэлийн сэтгэгдэл |

### Анхааруулга
JSONPlaceholder нь "fake" API тул POST/PUT/DELETE-ын өгөгдлийг үнэхээр хадгалдаггүй — гэхдээ зөв HTTP status (201, 200, 200) болон response body буцаадаг. Тест бичихэд тохиромжтой.

### Эхний амжилттай request
```
GET https://jsonplaceholder.typicode.com/posts/1
Status: 200 OK
```
