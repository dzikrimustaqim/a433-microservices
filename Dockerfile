# 1. Menggunakan base image resmi Node.js versi 14 untuk menjalankan aplikasi item-app
FROM node:14

# 2. Menentukan working directory di dalam container pada direktori /app
WORKDIR /app

# 3. Menyalin seluruh source code aplikasi dari host ke working directory /app di container
COPY . .

# 4. Menentukan environment variable agar aplikasi berjalan dalam production mode dan terhubung ke host database item-db
ENV NODE_ENV=production DB_HOST=item-db

# 5. Menginstal dependencies khusus production dan menjalankan proses build aplikasi
RUN npm install --production --unsafe-perm && npm run build

# 6. Mengekspos port 8080 sebagai port yang digunakan aplikasi di dalam container
EXPOSE 8080

# 7. Menjalankan server aplikasi dengan perintah npm start saat container diluncurkan
CMD ["npm", "start"]
