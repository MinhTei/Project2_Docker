# Giai đoạn 1: Build Frontend (Nếu client/ là code React/Vite/Vue)
FROM node:18-alpine as builder
WORKDIR /app/render_todo_project/client
COPY render_todo_project/client/package*.json ./
RUN npm install
COPY render_todo_project/client/ .
RUN npm run build # Lệnh build Frontend

# Giai đoạn 2: Build Backend và chạy Server
FROM node:18-alpine
WORKDIR /app/render_todo_project

# Copy package.json của BE (nếu BE có package.json riêng, nếu không dùng package.json gốc)
COPY render_todo_project/package*.json ./
RUN npm install

# Copy code BE và kết quả build FE
COPY render_todo_project/ .
# Giả sử file build FE được server.js phục vụ từ thư mục 'dist'
# COPY --from=builder /app/render_todo_project/client/dist /app/render_todo_project/client/dist 

# Giả sử server.js chạy ở cổng 3000
EXPOSE 3000
CMD ["node", "server.js"]