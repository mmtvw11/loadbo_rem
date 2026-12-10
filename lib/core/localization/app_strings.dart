import 'package:flutter/widgets.dart';

class AppStrings {
  const AppStrings._(this.languageCode);

  final String languageCode;

  static AppStrings of(BuildContext context) {
    final languageCode = Localizations.localeOf(context).languageCode;
    return AppStrings._(
      const {'en', 'ru', 'ky', 'uz'}.contains(languageCode)
          ? languageCode
          : 'ru',
    );
  }

  static const supportedLocales = [
    Locale('en'),
    Locale('ru'),
    Locale('ky'),
    Locale('uz'),
  ];

  static const _values = <String, Map<String, String>>{
    'en': {
      'appName': 'LoadBoard',
      'tagline': 'Find loads. Get the job. Deliver.',
      'start': 'Get started',
      'signIn': 'Sign in',
      'welcome': 'Welcome',
      'loginPrompt': 'Sign in to your account',
      'registerPrompt': 'Create an account',
      'chooseRole': 'Choose your role',
      'driver': 'Driver',
      'shipper': 'Shipper',
      'nameOrCompany': 'Name or company',
      'email': 'Email',
      'password': 'Password',
      'passwordTooShort': 'Password must be at least 8 characters',
      'invalidEmail': 'Enter a valid email address',
      'required': 'This field is required',
      'createAccount': 'Create account',
      'switchToRegister': 'Create an account',
      'switchToLogin': 'Already have an account? Sign in',
      'or': 'OR',
      'continueGoogle': 'Continue with Google',
      'continueApple': 'Continue with Apple',
      'socialUnavailable': 'Social sign-in will be available after setup.',
      'chooseLanguage': 'Language',
      'languageEnglish': 'English',
      'languageRussian': 'Russian',
      'languageKyrgyz': 'Kyrgyz',
      'languageUzbek': 'Uzbek',
      'loads': 'Loads',
      'myTrips': 'My trips',
      'myLoads': 'My loads',
      'messages': 'Messages',
      'more': 'More',
      'profile': 'Profile',
      'notifications': 'Notifications',
      'settings': 'Settings',
      'findLoad': 'Find a load',
      'createLoad': 'Create a load',
      'empty': 'Nothing here yet',
      'loadsEmpty':
          'Available loads will appear here after the backend is connected.',
      'tripsEmpty':
          'Your trips will appear here after the backend is connected.',
      'messagesEmpty':
          'Your conversations will appear here after the backend is connected.',
      'notificationsEmpty':
          'Updates about loads and trips will appear here.',
    },
    'ru': {
      'appName': 'LoadBoard',
      'tagline': 'Найдите грузы. Получите заказ. Доставьте.',
      'start': 'Начать работу',
      'signIn': 'Войти',
      'welcome': 'Добро пожаловать',
      'loginPrompt': 'Войдите в свой аккаунт',
      'registerPrompt': 'Создайте аккаунт',
      'chooseRole': 'Выберите роль',
      'driver': 'Водитель',
      'shipper': 'Заказчик',
      'nameOrCompany': 'Имя или название компании',
      'email': 'Email',
      'password': 'Пароль',
      'passwordTooShort': 'Пароль должен содержать минимум 8 символов',
      'invalidEmail': 'Введите корректный email',
      'required': 'Заполните это поле',
      'createAccount': 'Создать аккаунт',
      'switchToRegister': 'Создать аккаунт',
      'switchToLogin': 'Уже есть аккаунт? Войти',
      'or': 'ИЛИ',
      'continueGoogle': 'Продолжить с Google',
      'continueApple': 'Продолжить с Apple',
      'socialUnavailable': 'Вход через соцсети подключим позже.',
      'chooseLanguage': 'Язык',
      'languageEnglish': 'Английский',
      'languageRussian': 'Русский',
      'languageKyrgyz': 'Кыргызский',
      'languageUzbek': 'Узбекский',
      'loads': 'Грузы',
      'myTrips': 'Мои перевозки',
      'myLoads': 'Мои грузы',
      'messages': 'Сообщения',
      'more': 'Ещё',
      'profile': 'Профиль',
      'notifications': 'Уведомления',
      'settings': 'Настройки',
      'findLoad': 'Найти груз',
      'createLoad': 'Создать груз',
      'empty': 'Ещё пусто',
      'loadsEmpty':
          'Доступные грузы появятся здесь после подключения backend.',
      'tripsEmpty':
          'Ваши перевозки появятся здесь после подключения backend.',
      'messagesEmpty': 'Переписки появятся здесь после подключения backend.',
      'notificationsEmpty':
          'Здесь появятся обновления по грузам и перевозкам.',
    },
    'ky': {
      'appName': 'LoadBoard',
      'tagline': 'Жүк табыңыз. Буйрутма алыңыз. Жеткириңиз.',
      'start': 'Баштоо',
      'signIn': 'Кирүү',
      'welcome': 'Кош келиңиз',
      'loginPrompt': 'Аккаунтуңузга кириңиз',
      'registerPrompt': 'Аккаунт түзүү',
      'chooseRole': 'Ролуңузду тандаңыз',
      'driver': 'Айдоочу',
      'shipper': 'Жүк жөнөтүүчү',
      'nameOrCompany': 'Атыңыз же компаниянын аталышы',
      'email': 'Email',
      'password': 'Сырсөз',
      'passwordTooShort': 'Сырсөз кеминде 8 белгиден турушу керек',
      'invalidEmail': 'Туура email киргизиңиз',
      'required': 'Бул талааны толтуруңуз',
      'createAccount': 'Аккаунт түзүү',
      'switchToRegister': 'Аккаунт түзүү',
      'switchToLogin': 'Аккаунтуңуз барбы? Кирүү',
      'or': 'ЖЕ',
      'continueGoogle': 'Google менен улантуу',
      'continueApple': 'Apple менен улантуу',
      'socialUnavailable': 'Социалдык тармак аркылуу кирүү кийин кошулат.',
      'chooseLanguage': 'Тил',
      'languageEnglish': 'Англисче',
      'languageRussian': 'Орусча',
      'languageKyrgyz': 'Кыргызча',
      'languageUzbek': 'Өзбекче',
      'loads': 'Жүктөр',
      'myTrips': 'Менин каттамдарым',
      'myLoads': 'Жүктөрүм',
      'messages': 'Билдирүүлөр',
      'more': 'Дагы',
      'profile': 'Профиль',
      'notifications': 'Билдирмелер',
      'settings': 'Жөндөөлөр',
      'findLoad': 'Жүк издөө',
      'createLoad': 'Жүк түзүү',
      'empty': 'Азырынча бош',
      'loadsEmpty':
          'Backend кошулгандан кийин жеткиликтүү жүктөр ушул жерде көрүнөт.',
      'tripsEmpty':
          'Backend кошулгандан кийин каттамдарыңыз ушул жерде көрүнөт.',
      'messagesEmpty':
          'Backend кошулгандан кийин сүйлөшүүлөрүңүз ушул жерде көрүнөт.',
      'notificationsEmpty':
          'Жүктөр жана каттамдар тууралуу жаңылыктар ушул жерде көрүнөт.',
    },
    'uz': {
      'appName': 'LoadBoard',
      'tagline': 'Yuk toping. Buyurtma oling. Yetkazib bering.',
      'start': 'Boshlash',
      'signIn': 'Kirish',
      'welcome': 'Xush kelibsiz',
      'loginPrompt': 'Hisobingizga kiring',
      'registerPrompt': 'Hisob yarating',
      'chooseRole': 'Rolingizni tanlang',
      'driver': 'Haydovchi',
      'shipper': 'Yuk jo‘natuvchi',
      'nameOrCompany': 'Ism yoki kompaniya nomi',
      'email': 'Email',
      'password': 'Parol',
      'passwordTooShort': 'Parol kamida 8 ta belgidan iborat bo‘lishi kerak',
      'invalidEmail': 'To‘g‘ri email kiriting',
      'required': 'Bu maydonni to‘ldiring',
      'createAccount': 'Hisob yaratish',
      'switchToRegister': 'Hisob yaratish',
      'switchToLogin': 'Hisobingiz bormi? Kirish',
      'or': 'YOKI',
      'continueGoogle': 'Google bilan davom etish',
      'continueApple': 'Apple bilan davom etish',
      'socialUnavailable': 'Ijtimoiy tarmoq orqali kirish keyin ulanadi.',
      'chooseLanguage': 'Til',
      'languageEnglish': 'Inglizcha',
      'languageRussian': 'Ruscha',
      'languageKyrgyz': 'Qirg‘izcha',
      'languageUzbek': 'O‘zbekcha',
      'loads': 'Yuklar',
      'myTrips': 'Safarlarim',
      'myLoads': 'Yuklarim',
      'messages': 'Xabarlar',
      'more': 'Yana',
      'profile': 'Profil',
      'notifications': 'Bildirishnomalar',
      'settings': 'Sozlamalar',
      'findLoad': 'Yuk qidirish',
      'createLoad': 'Yuk yaratish',
      'empty': 'Hozircha bo‘sh',
      'loadsEmpty':
          'Backend ulangandan so‘ng mavjud yuklar shu yerda ko‘rinadi.',
      'tripsEmpty':
          'Backend ulangandan so‘ng safarlaringiz shu yerda ko‘rinadi.',
      'messagesEmpty':
          'Backend ulangandan so‘ng suhbatlaringiz shu yerda ko‘rinadi.',
      'notificationsEmpty':
          'Yuklar va safarlar haqidagi yangiliklar shu yerda ko‘rinadi.',
    },
  };

  String text(String key) =>
      _values[languageCode]?[key] ?? _values['ru']![key] ?? key;

  String get appName => text('appName');
  String get tagline => text('tagline');
  String get start => text('start');
  String get signIn => text('signIn');
  String get welcome => text('welcome');
  String get loginPrompt => text('loginPrompt');
  String get registerPrompt => text('registerPrompt');
  String get chooseRole => text('chooseRole');
  String get driver => text('driver');
  String get shipper => text('shipper');
  String get nameOrCompany => text('nameOrCompany');
  String get email => text('email');
  String get password => text('password');
  String get passwordTooShort => text('passwordTooShort');
  String get invalidEmail => text('invalidEmail');
  String get required => text('required');
  String get createAccount => text('createAccount');
  String get switchToRegister => text('switchToRegister');
  String get switchToLogin => text('switchToLogin');
  String get or => text('or');
  String get continueGoogle => text('continueGoogle');
  String get continueApple => text('continueApple');
  String get socialUnavailable => text('socialUnavailable');
  String get chooseLanguage => text('chooseLanguage');
  String get loads => text('loads');
  String get myTrips => text('myTrips');
  String get myLoads => text('myLoads');
  String get messages => text('messages');
  String get more => text('more');
  String get profile => text('profile');
  String get notifications => text('notifications');
  String get settings => text('settings');
  String get findLoad => text('findLoad');
  String get createLoad => text('createLoad');
  String get empty => text('empty');
  String get loadsEmpty => text('loadsEmpty');
  String get tripsEmpty => text('tripsEmpty');
  String get messagesEmpty => text('messagesEmpty');
  String get notificationsEmpty => text('notificationsEmpty');
}