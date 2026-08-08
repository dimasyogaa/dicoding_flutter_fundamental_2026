class RestaurantAppString {
  static const appName = 'Y Restaurant App';
  static const textHome = 'Beranda';
  static const textDetail = 'Detail';
  static const textSearch = 'Cari';
  static const textFavorite = 'Favorit';
  static const textRetry = 'Coba Lagi';
  static const textDash = '-';
  static const textEmpty = '';
  static const textNetworkError =
      'Tidak dapat terhubung ke server. Coba beberapa saat lagi.';

  static const detailRouteArgumentError =
      'NavigationRoute.detailRoute membutuhkan '
      'DetailRouteArguments atau String restaurantId.';

  static const apiBaseUrl = 'https://restaurant-api.dicoding.dev';
  static const apiPathList = '/list';
  static const apiPathSearch = '/search';
  static const apiPathDetail = '/detail';
  static const apiPathReview = '/review';
  static const apiQueryKey = 'q';
  static const apiHeaderContentType = 'Content-Type';
  static const apiHeaderApplicationJson = 'application/json';
  static const apiErrorLoadList = 'Gagal memuat daftar restoran';
  static const apiErrorLoadDetail = 'Gagal memuat detail restoran';

  static const settingSaveSuccess = 'Pengaturan berhasil disimpan';
  static const settingGetSuccess = 'Pengaturan berhasil diambil';
  static const settingError = 'Gagal mengubah pengaturan';
  static const errorSaveSetting = 'Gagal menyimpan pengaturan';
  static const errorGetSetting = 'Gagal memuat pengaturan';
  static const settingsTitle = 'Pengaturan';
  static const settingsThemeSectionTitle = 'Tema';
  static const settingsReminderSectionTitle = 'Daily Reminder';
  static const settingsReminderTitle = 'Pengingat makan siang';
  static const settingsReminderSubtitle =
      'Aktifkan notifikasi setiap hari pukul 11.00 Pagi';
  static const settingsReminderUnsupportedSubtitle =
      'Fitur ini tersedia di Android dan iOS';

  static const dailyReminderPermissionDenied =
      'Izin notifikasi diperlukan untuk mengaktifkan daily reminder';
  static const dailyReminderUnsupportedPlatform =
      'Daily reminder belum didukung di platform ini';
  static const dailyReminderRollbackFailed =
      'Gagal mengubah pengaturan reminder. Status reminder mungkin belum sinkron, silakan coba lagi.';
  static const dailyReminderChannelId = 'daily_reminder_channel';
  static const dailyReminderChannelName = 'Daily Reminder';
  static const dailyReminderChannelDescription =
      'Notifikasi pengingat makan siang setiap hari';
  static const dailyReminderNotificationTitle = 'Waktunya makan siang';
  static const dailyReminderNotificationBody =
      'Buka Y Restaurant dan temukan tempat makan untuk siang ini.';
  static const dailyReminderNotificationIcon = 'app_icon_notif';

  static const apiResponseRestaurantsKey = 'restaurants';
  static const apiResponseNameKey = 'name';
  static const apiResponseCityKey = 'city';

  static String dailyReminderNotificationBodyWithData(
    String name,
    String city,
  ) =>
      'Coba makan siang di $name, $city! Buka $appName untuk info lebih lanjut.';
  static const dailyReminderNotificationId = 1100;
  static const dailyReminderScheduledHour = 11;

  static String apiErrorSearch(int statusCode) =>
      'Gagal mencari restoran: $statusCode';

  static String apiErrorPostReview(int statusCode) =>
      'Gagal mengirim ulasan: $statusCode';

  static const homeTitle = 'Y Restaurant';
  static const homeSubtitle = 'Rekomendasi restoran untukmu!';
  static const homeSettingsTooltip = 'Buka pengaturan';
  static const homeEmptyRestaurant = 'Data restaurant kosong';
  static const homeErrorLoadRestaurant = 'Gagal memuat data restoran';
  static const favoriteSubtitle = 'Daftar restoran yang kamu simpan';
  static const favoriteEmptyRestaurant = 'Belum ada restoran favorit';
  static const favoriteErrorLoadRestaurant = 'Gagal memuat daftar favorit';

  static const themeLightTitle = 'Terang';
  static const themeDarkTitle = 'Gelap';
  static const themeLightSubtitle = 'Selalu gunakan tema terang';
  static const themeDarkSubtitle = 'Selalu gunakan tema gelap';
  static const themeSystemTitle = 'Berdasarkan Tema Perangkat';
  static const themeSystemSubtitle = 'Ikuti pengaturan tema perangkat';

  static const searchHintRestaurantOrCity = 'Cari nama restoran atau kota';
  static const searchEmptyTitle = 'Temukan Restoran Favoritmu';
  static const searchEmptySubtitle =
      'Cari berdasarkan nama restoran yang ingin kamu kunjungi';
  static const searchErrorTitle = 'Pencarian gagal';
  static const searchHeaderTitle = 'Cari Restoran';
  static const searchHeaderSubtitle = 'Cari restoran yang kamu inginkan!';

  static String searchNotFoundByQuery(String query) =>
      'Restoran untuk "$query" tidak ditemukan';

  static const detailErrorLoadRestaurant = 'Gagal memuat detail restoran';
  static const detailFoodMenuLabel = 'Makanan';
  static const detailDrinkMenuLabel = 'Minuman';
  static const detailMenuTitle = 'Menu';
  static const detailUserReviewTitle = 'Ulasan Pengguna';
  static const detailShareReview = 'Bagikan ulasanmu';
  static const detailNameLabel = 'Nama';
  static const detailNameHint = 'Masukkan nama kamu';
  static const detailNameRequired = 'Nama wajib diisi';
  static const detailReviewLabel = 'Ulasan';
  static const detailReviewHint = 'Tulis ulasan restoran';
  static const detailReviewRequired = 'Ulasan wajib diisi';
  static const detailReviewSending = 'Mengirim...';
  static const detailReviewSubmit = 'Kirim Ulasan';
  static const detailReviewSuccess = 'Ulasan berhasil dikirim';
  static const detailNoReviewYet = 'Belum ada review';
  static const detailAnonymousUser = 'Pengguna';
  static const detailMenuNotAvailable = 'Belum tersedia';

  static String detailCategory(String category) => 'Kategori : $category';

  static const providerErrorSearchRestaurant = 'Gagal mencari restoran';
  static const providerErrorLoadFavoriteRestaurant =
      'Gagal memuat restoran favorit';
  static const providerErrorAddFavoriteRestaurant =
      'Gagal menambahkan restoran ke favorit';
  static const providerErrorRemoveFavoriteRestaurant =
      'Gagal menghapus restoran dari favorit';
  static const providerErrorSubmitReviewEmpty = 'Nama dan ulasan wajib diisi';
  static const providerErrorSubmitReviewFailed = 'Gagal mengirim ulasan';

  static String imageMediumUrl(String pictureId) =>
      '$apiBaseUrl$imagePathMedium/$pictureId';

  static String imageLargeUrl(String pictureId) =>
      '$apiBaseUrl$imagePathLarge/$pictureId';

  static String heroTagRestaurant(String pictureId) =>
      'restaurant-img-$pictureId';

  static const imagePathMedium = '/images/medium';
  static const imagePathLarge = '/images/large';
}
