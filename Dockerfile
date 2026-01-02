# 1. Adım: Ubuntu'nun en son sürümünü baz al
FROM ubuntu:latest

# 2. Adım: Yazar bilgisi (Opsiyonel ama ödevde şık durur)
LABEL maintainer="senin-mail-adresin@example.com"

# 3. Adım: Paketleri güncelle ve Apache web sunucusunu kur
# (-y parametresi 'evet' diyerek onayı otomatik geçer)
RUN apt-get update && apt-get install -y apache2

# 4. Adım: Hazırladığımız index.html dosyasını
# konteynerin içindeki web klasörüne kopyala
COPY index.html /var/www/html/index.html

# 5. Adım: 80 portunu dışarıya açacağımızı belirt
EXPOSE 80

# 6. Adım: Konteyner başladığında Apache'yi çalıştır
CMD ["/usr/sbin/apache2ctl", "-D", "FOREGROUND"]