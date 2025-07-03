import 'package:get/get.dart';

class PrivacySecurityController extends GetxController {
  final sections = <_Section>[
    _Section(
      title: '1.1 Kişisel Bilgiler',
      paragraphs: [
        'Dentisi, sizden topladığı kişisel bilgileri yalnızca uygulama içi hizmetlerin sunulması, randevu süreçlerinin yönetilmesi ve kullanıcı deneyiminizin iyileştirilmesi amacıyla kullanır. Adınız, iletişim bilgileriniz ve tercihleriniz gibi verileriniz asla izinsiz olarak üçüncü kişilerle paylaşılmaz.',
      ],
    ),
    _Section(
      title: '1.2 Kullanım Verileri',
      paragraphs: [
        'Uygulamamız ile olan etkileşimleriniz (ör. ziyaret ettiğiniz sayfalar, tercih ettiğiniz ayarlar) kullanım verisi olarak kaydedilir. Bu bilgiler hizmet kalitemizi artırmak ve size daha iyi bir deneyim sunmak amacıyla analiz edilir.',
      ],
    ),
    _Section(
      title: '2.1 Hizmet Sunumu',
      paragraphs: [
        'Topladığımız veriler, randevu işlemleri, bilgilendirme mesajları gönderimi ve müşteri desteği gibi temel hizmetleri sunmak için kullanılır.',
      ],
    ),
    _Section(
      title: '2.2 Kişiselleştirme',
      paragraphs: [
        'Dentisi, hizmet ve içerikleri size özel hale getirmek için tercihlerinizi ve kullanım alışkanlıklarınızı değerlendirir; böylece ilginizi çekebilecek içerik ve öneriler sunar.',
      ],
    ),
    _Section(
      title: '3.1 Üçüncü Taraf Hizmet Sağlayıcıları',
      paragraphs: [
        'Verileriniz yalnızca güvenilir iş ortaklarımızla, örneğin ödeme altyapı sağlayıcıları ve analiz hizmetleri sunan firmalarla, hizmetlerin yerine getirilebilmesi için paylaşılır.',
      ],
    ),
    _Section(
      title: '3.2 Yasal Yükümlülükler',
      paragraphs: [
        'Kanunlarca zorunlu kılındığında, verileriniz yetkili mercilerle paylaşılabilir. Bu yalnızca yasal bir gereklilik olduğunda gerçekleştirilir.',
      ],
    ),
    _Section(
      title: '4.1 İletişim Tercihleri',
      paragraphs: [
        'Tanıtım mesajlarını almak istemiyorsanız ya da iletişim tercihlerinizi değiştirmek isterseniz, hesap ayarlarınızdan kolayca düzenleme yapabilirsiniz.',
      ],
    ),
    _Section(
      title: '4.2 Bilgiye Erişim ve Güncelleme',
      paragraphs: [
        'Dilediğiniz zaman bizimle iletişime geçerek kişisel bilgilerinize erişebilir, güncelleyebilir ya da silinmesini talep edebilirsiniz.',
      ],
    ),
    _Section(
      title: '5.1 Veri Güvenliği',
      paragraphs: [
        'Dentisi, bilgilerinizin güvenliğini sağlamak için modern şifreleme teknolojileri ve erişim kontrol önlemleri uygular. Yetkisiz erişimi önlemek için gerekli tüm teknik ve idari tedbirler alınmaktadır.',
      ],
    ),
    _Section(
      title: '5.2 Saklama Süresi',
      paragraphs: [
        'Kişisel verileriniz yalnızca bu politikada belirtilen amaçlar için gerekli olduğu sürece saklanır. Gerekli süre sona erdiğinde güvenli bir şekilde silinir ya da anonim hale getirilir.',
      ],
    ),
    _Section(
      title: '6.1 Yaş Sınırı',
      paragraphs: [
        'Dentisi uygulaması 18 yaşından küçük kullanıcılar için tasarlanmamıştır ve bu yaş grubundaki kişilere yönelik hizmet sunulmaz.',
      ],
    ),
    _Section(
      title: '7.1 Politika Değişiklikleri',
      paragraphs: [
        'Bu gizlilik ve güvenlik politikası zaman zaman güncellenebilir. Yapılan değişiklikler e-posta yoluyla veya uygulama/web sitemiz üzerinden duyurulur.',
      ],
    ),
  ].obs();
}

class _Section {
  final String title;
  final List<String> paragraphs;
  _Section({required this.title, required this.paragraphs});
}
