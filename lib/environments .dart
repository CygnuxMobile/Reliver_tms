abstract class AppEnvironments {
  static String baseurl = "https://relivrapi.cygnux.in/";
  static String title = "Relivr";
  static String version = 'v 07.04.26';
  static List<String> dashBordList = [
    'quickDocket',
    'gcn',
    // "manifestWithoutScening",
    // "thcWithoutScening",
    // "stockUpdateWithoutScening",
    // "arrivalWithoutScening",
    // "thc",
    // 'arrival',
    // 'stockUpdate',
    // 'pod',
    // 'unloadingSheet',

    // 'attendance',
    // 'tracking',
    // 'drs',
    // 'prq'
  ];

  /// Initial setup method without environment enum
  static void setup() {
    // Standard configuration for Relivr
  }
}
