# Firebase Qurulum Bələdçisi

Bu tətbiqdə istifadəçilərin girişi (Auth) və məlumatların saxlanması (Firestore) üçün Firebase lazımdır. Aşağıdakı addımları yerinə yetirin:

## 1. Firebase Layihəsi Yaradın
1. [Firebase Console](https://console.firebase.google.com/)-a daxil olun.
2. **"Add project"** düyməsinə basın.
3. Layihə adı qoyun (məsələn: `SporApp`).
4. Google Analytics-i söndürə bilərsiniz (sadəlik üçün).
5. **"Create Project"** deyin.

## 2. Authentication (Giriş) Aktivləşdirin
1. Sol menyudan **Build** -> **Authentication** seçin.
2. **"Get Started"** düyməsinə basın.
3. **Sign-in method** bölməsində **Email/Password** seçin.
4. **Enable** edin və yadda saxlayın (Save).

## 3. Firestore Database (Verilənlər Bazası)
1. Sol menyudan **Build** -> **Firestore Database** seçin.
2. **"Create Database"** düyməsinə basın.
3. Region olaraq **nam5 (us-central)** və ya yaxın bir yer seçin.
4. **Start in Test Mode** seçin (bu, 30 gün ərzində hər kəsə oxuyub-yazmağa icazə verir, inkişaf mərhələsi üçün rahatdır).

## 4. Tətbiqi Əlaqələndirin (Android üçün)
Flutter quraşdırdıqdan və `flutter create .` etdikdən sonra:

1. Firebase Console-da **Project Overview** (Ev işarəsi) səhifəsinə qayıdın.
2. **Android** işarəsinə (robot) basın.
3. **Android package name**: `com.example.spor_app` (bunu `frontend/android/app/build.gradle` faylında `applicationId` hissəsində yoxlayın, eyni olmalıdır).
4. **Register app** düyməsinə basın.
5. **Download google-services.json** düyməsinə basın.
6. Bu faylı kompüterinizdə layihənin içinə atın: 
   `SporApp/frontend/android/app/google-services.json`

## 5. Kodu Aktivləşdirin
Sonda `frontend/lib/main.dart` faylını açın və şərhləri (comment) silin:

```dart
// main.dart faylında bu sətirləri aktivləşdirin (şərhdən çıxarın):

// import 'firebase_options.dart'; 
// await Firebase.initializeApp(...);
```

*Qeyd: Əgər `FlutterFire CLI` istifadə etsəniz (tövsiyə olunur), o avtomatik hər şeyi qurur. Amma yuxarıdakı manual üsul da işləyir.*
