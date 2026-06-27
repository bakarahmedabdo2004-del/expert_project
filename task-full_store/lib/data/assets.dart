/// Single source of truth for every image asset in the app.
/// Drop your files into the matching folders under assets/ and they will
/// automatically be picked up by the widgets that reference these paths.
///
/// Folder layout expected inside your project root:
///
///   assets/
///   ├── banners/
///   │   ├── banner_creams.jpg        ← Home carousel slide 1
///   │   └── banner_supplements.jpg  ← Home carousel slide 2
///   ├── products/
///   │   ├── cetaphil_moisturizer.jpg
///   │   ├── daily_multivitamin.jpg
///   │   ├── panadol_advance.jpg
///   │   ├── otrivin_spray.jpg
///   │   └── vitamin_c.jpg
///   ├── devices/
///   │   ├── blood_pressure_monitor.jpg
///   │   ├── thermometer.jpg
///   │   └── pulse_oximeter.jpg
///   └── categories/
///       ├── personal_accessories.jpg
///       ├── personal_care.jpg
///       ├── mens_perfumes.jpg
///       ├── womens_perfumes.jpg
///       ├── creams.jpg
///       ├── body_care.jpg
///       ├── medical_devices.jpg
///       ├── assistive_products.jpg
///       ├── prosthetics.jpg
///       └── medicines_pharmacy.jpg
library;

class Assets {
  Assets._();

  static const String _pkg = 'packages/app_links_edited/';

  // ── Banners ────────────────────────────────────────────────────────────────
  static const String bannerCreams       = '${_pkg}assets/images/banners/banner_creams.jpg';
  static const String bannerSupplements  = '${_pkg}assets/images/banners/banner_supplements.jpg';

  // ── Best Sellers ──────────────────────────────────────────────────────────
  static const String cetaphilMoisturizer = '${_pkg}assets/images/products/medicine2.jpeg';
  static const String dailyMultivitamin   = '${_pkg}assets/images/products/medicine3.jpeg';

  // ── Pharmacy Highlights ───────────────────────────────────────────────────
  static const String panadolAdvance = '${_pkg}assets/images/products/medicine2.jpeg';
  static const String otrivinSpray   = '${_pkg}assets/images/products/medicine2.jpeg';
  static const String vitaminC       = '${_pkg}assets/images/products/medicine3.jpeg';

  // ── Medical Devices ───────────────────────────────────────────────────────
  static const String bloodPressureMonitor = '${_pkg}assets/images/devices/hand_device.jpeg';
  static const String thermometer          = '${_pkg}assets/images/devices/heart_rate_monitor.jpeg';
  static const String pulseOximeter        = '${_pkg}assets/images/devices/shoulder_device.jpeg';

  // ── Categories ────────────────────────────────────────────────────────────
  static const String catPersonalAccessories = '${_pkg}assets/images/categories/perfume1.jpeg';
  static const String catPersonalCare        = '${_pkg}assets/images/categories/perfume2.jpeg';
  static const String catMensPerfumes        = '${_pkg}assets/images/categories/glasses.jpeg';
  static const String catWomensPerfumes      = '${_pkg}assets/images/categories/cream2.jpeg';
  static const String catCreams              = '${_pkg}assets/images/categories/cream1.jpeg';
  static const String catBodyCare            = '${_pkg}assets/images/categories/cream2.jpeg';
  static const String catMedicalDevices      = '${_pkg}assets/images/devices/hand_device.jpeg';
  static const String catAssistiveProducts   = '${_pkg}assets/images/categories/perfume2.jpeg';
  static const String catProsthetics         = '${_pkg}assets/images/categories/glasses.jpeg';
  static const String catMedicines           = '${_pkg}assets/images/categories/cream1.jpeg';
}

