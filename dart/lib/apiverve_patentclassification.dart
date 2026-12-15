/// Patent Classification Lookup API client for Dart/Flutter
///
/// Patent Classification Lookup explains Cooperative Patent Classification (CPC) codes: pass a section, class, subclass or group (H, H01, H01M, H01M10/613) and get its title, its parents up to the section, how many US patents use it and the codes below it. Or search subclass and main-group titles by keyword (search=battery, search=machine learning) to find the codes for a technology.
///
/// For more information, visit: https://apiverve.com/marketplace/patentclassification?utm_source=dart&utm_medium=referral&utm_content=readme
library apiverve_patentclassification;

export 'src/client.dart';
export 'src/models.dart';
