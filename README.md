# MarjPilot
Temizlik şirketleri için müşteri, personel, görev ve kârlılık yönetimi.

## MVP durumu
Bu ilk sürüm Flutter ile hazırlanmış, örnek veriler kullanan bir arayüz prototipidir. Ekranlar arasında gezinme, örnek görev durumunu değiştirme, müşteri/personel ekleme ve gider ekleme çalışır. Veriler şu an uygulama belleğindedir; uygulama kapatılınca kalıcı değildir. Supabase bağlantısı ve gerçek kimlik doğrulama henüz etkin değildir.

## APK
GitHub Actions > Build MarjPilot Android APK > Run workflow. Başarılı çalışmanın Artifacts bölümünden marjpilot-android-release dosyasını indirin.

## Supabase
İlk şema supabase/schema.sql içindedir. Canlı kullanımdan önce organizasyon kurulum akışı, rol bazlı erişim politikaları ve RLS testleri tamamlanmalıdır.
