# Roadmap Fullstack JavaScript

---

## 1. Kiến thức nền tảng

- **HTML cơ bản**
  - Cấu trúc trang HTML
  - Thẻ phổ biến: `div`, `span`, `header`, `footer`, `nav`, `section`, `article`
  - Form, input, button, select, textarea
- **CSS cơ bản & nâng cao**
  - Selector, box model, margin, padding, border, background
  - Flexbox, Grid, Responsive Design
  - Animation, Transition
  - SASS/SCSS (tiền xử lý CSS)
- **JavaScript căn bản**
  - Biến, kiểu dữ liệu, toán tử
  - Hàm, scope, closure, callback, promise
  - Array, Object, Map, Set, Date
  - ES6+: arrow function, destructuring, spread/rest, class, module
- **Git & GitHub**
  - clone, pull, push, commit, branch, merge
  - Pull Request, conflict, revert, reset
  - Workflow teamwork (fork, code review)

---

## 2. Frontend JavaScript

- **DOM Manipulation**
  - Truy cập, thay đổi nội dung HTML/CSS qua JS
  - Thêm/xóa/sửa element động
- **Event Handling**
  - `addEventListener`, các loại sự kiện (click, change, submit, keyup…)
  - Ngăn chặn hành động mặc định, bubbling, delegation
- **Fetch API/AJAX**
  - Gửi request GET/POST/PUT/DELETE tới server
  - Xử lý dữ liệu trả về (JSON, XML…)
- **Responsive Design**
  - Media query trong CSS
  - Thiết kế mobile-first
- **React (hoặc Angular/Vue)**
  - JSX, Component, Props, State, Lifecycle
  - Event trong React, Forms, Controlled/Uncontrolled component
  - React Router: điều hướng trang
  - Quản lý state nâng cao: Redux, Context API
  - Hooks: `useState`, `useEffect`, `useRef`, `useContext`, custom hooks
  - Fetch API với React (sử dụng axios, fetch…)
  - Xây dựng UI với thư viện: Material UI, Ant Design, Tailwind CSS
- **Testing Frontend**
  - Jest cơ bản: test unit, test component
  - React Testing Library: test tương tác component
- **Build tool**
  - Vite, Webpack: cấu hình build, bundle, optimize source code
  - Babel: chuyển đổi JS ES6+ sang ES5

---

## 3. Backend JavaScript

- **Node.js**
  - Cách chạy JS ngoài trình duyệt
  - Modules: CommonJS, ES Modules
  - File System: đọc/ghi file, folder
  - Events, Streams, Buffer
  - Package Manager: npm, yarn
- **Express.js**
  - Tạo server, cấu hình middleware
  - Routing: GET/POST/PUT/DELETE
  - Handling params, query, body
  - Tích hợp template engine: ejs, pug
  - Xử lý lỗi (error middleware)
  - Logging: Winston, Morgan
- **Database**
  - Kết nối MongoDB: mongoose cơ bản, schema, model, query
  - Kết nối PostgreSQL/MySQL: ORM (Sequelize, Prisma), model, query
  - CRUD API: tạo, đọc, cập nhật, xóa dữ liệu
  - Pagination, Sorting, Filtering
- **Authentication & Authorization**
  - JWT: tạo, verify, giải thích cấu trúc token
  - OAuth2, Social login (Google, Facebook…)
  - Hash password với bcrypt
- **Validation**
  - Kiểm tra dữ liệu gửi lên (express-validator, joi)
- **File Upload**
  - Xử lý upload file với multer
- **WebSockets**
  - socket.io: tạo ứng dụng chat, real-time notification
- **Testing Backend**
  - Mocha, Chai: unit test, integration test
  - Supertest: test endpoint REST API

---

## 4. Database

- **MongoDB**
  - Cài đặt, cấu trúc document, collection
  - CRUD, query nâng cao, index
  - Aggregate, lookup (join)
  - Mongoose: tạo schema, model, middleware
- **SQL (PostgreSQL/MySQL)**
  - Cấu trúc bảng, quan hệ, primary key, foreign key
  - CRUD, JOIN, GROUP BY, ORDER BY
  - ORM: Sequelize (model, migration), Prisma (schema, query)
  - Index, Transaction
- **Cơ bản về tối ưu database**
  - Indexing, caching, backup

---

## 5. DevOps & Triển khai

- **Docker**
  - Dockerfile, build image, run container
  - Docker Compose: chạy nhiều service (database + app)
- **CI/CD**
  - GitHub Actions: build/test/deploy tự động
  - Jenkins căn bản
- **Deploy**
  - Heroku: deploy app Node, React
  - Vercel, Netlify: deploy frontend
  - AWS, DigitalOcean: server cloud
- **Quản lý môi trường**
  - .env file, biến môi trường, secrets

---

## 6. Kỹ năng bổ trợ

- **RESTful API**
  - Quy tắc đặt endpoint, version, chuẩn hóa response
  - Status code, error code chuẩn
- **GraphQL**
  - Schema, query, mutation
  - Apollo Client/Server
- **Bảo mật**
  - XSS, CSRF, CORS, rate limiting, helmet, sanitize input
- **Clean Code & Design Patterns**
  - SOLID, DRY, KISS
  - Singleton, Factory, Observer, MVC
- **Document API**
  - Swagger/OpenAPI: viết tài liệu endpoint, test trực tiếp
  - Postman: tạo collection, test API tự động
- **Tối ưu hiệu suất**
  - Lazy loading, code splitting frontend
  - Cache (Redis, memory cache) backend
  - SEO cơ bản cho web app

---

## 7. Thực hành dự án

- **Dự án nhỏ**
  - To-do List app (React + Node + MongoDB)
  - Blog cá nhân (Có auth, CRUD post/comment)
  - Website bán hàng (Giỏ hàng, thanh toán, quản lý sản phẩm)
- **Dự án lớn**
  - Social Network (Chat, notification, friend system)
  - Chat app realtime (WebSocket + REST API)
  - Hệ thống quản lý (Dashboard, phân quyền, quản lý dữ liệu)
- **Teamwork**
  - Code review, pull request, quản lý task (Trello, Jira)
  - Phân chia module, giao tiếp trong team

---

## 8. Tài nguyên học tập

- [roadmap.sh Fullstack JavaScript](https://roadmap.sh/full-stack-javascript-developer)
- [freeCodeCamp](https://www.freecodecamp.org/)
- [JavaScript.info](https://javascript.info/)
- [MDN Web Docs](https://developer.mozilla.org/vi/)
- [Node.js Docs](https://nodejs.org/en/docs/)
- [React Docs](https://react.dev/)
- [Express Docs](https://expressjs.com/)
- [MongoDB Docs](https://www.mongodb.com/docs/)
- [PostgreSQL Docs](https://www.postgresql.org/docs/)
- [Docker Docs](https://docs.docker.com/)
- [Swagger Docs](https://swagger.io/docs/)

---

**Lưu ý:**  
Bạn nên học từng phần theo thứ tự, thực hành dự án nhỏ và lớn song song, luôn cập nhật công nghệ mới và kỹ năng teamwork.
