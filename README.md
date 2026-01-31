# 30 Günlük Spor Tətbiqi (SporApp)

Bu layihə Flutter ilə yazılmış 30 günlük evdə məşq tətbiqidir.

## Struktur

Layihə iki əsas hissəyə ayrılıb:
- **frontend/**: Flutter tətbiqinin kodları (Ekranlar, Data, Modeller).
- **backend/**: Gələcəkdə server tərəfi (Firebase Functions və ya API) üçün nəzərdə tutulub.

## Necə İşə Salmaq Olar?

### 1. Flutter SDK-nı Quraşdırın
Əgər artıq yükləmisinizsə, bu addımı keçin.
- `flutter.zip` faylını çıxarın (məsələn `C:\src\flutter`).
- `bin` qovluğunu PATH-ə əlavə edin.
- `flutter doctor` əmrini işlədin.

### 2. Tətbiqi Hazırlayın

Terminalı açın və `frontend` qovluğuna keçin:
```bash
cd frontend
```

Layihə fayllarını (android/ios qovluqlarını) yaradın:
```bash
flutter create .
```

Lazımi paketləri yükləyin:
```bash
flutter pub get
```

### 3. İşə Salın
Emulyatoru açın və ya real cihazı qoşun, sonra:
```bash
flutter run
```

## Xüsusiyyətlər
- 30 günlük məşq planı (JSON data).
- Tamamlanmış günlərin izlənməsi.
- Video təlimat (placeholder).
- Profil ekranı.

## Qeydlər
- `video_player` paketi əlavə olunub, lakin real videolar olmadığı üçün hələlik ikonlar istifadə olunur.
- Firebase Auth üçün `login_screen.dart` hazırdır, lakin `firebase_auth` konfiqurasiyası (`flutterfire configure`) edilməlidir.
