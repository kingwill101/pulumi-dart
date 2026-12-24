// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings specific to keys that can be used by Android apps.
class const GoogleCloudRecaptchaenterpriseV1AndroidKeySettingsResponse({
  /// Optional. If set to true, allowed_package_names are not enforced.
  required final pulumi.Input<bool> allowAllPackageNames,

  /// Optional. Android package names of apps allowed to use the key. Example: 'com.companyname.appname'
  required final pulumi.Input<List<String>> allowedPackageNames,

  /// Optional. Set to true for keys that are used in an Android application that is available for download in app stores in addition to the Google Play Store.
  required final pulumi.Input<bool> supportNonGoogleAppStoreDistribution,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAllPackageNames': allowAllPackageNames,
      'allowedPackageNames': allowedPackageNames,
      'supportNonGoogleAppStoreDistribution':
          supportNonGoogleAppStoreDistribution,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAllPackageNames: pulumi.decodeInput(
        map['allowAllPackageNames'],
        pulumi.decodeBool,
      ),
      allowedPackageNames: pulumi.decodeInput(
        map['allowedPackageNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportNonGoogleAppStoreDistribution: pulumi.decodeInput(
        map['supportNonGoogleAppStoreDistribution'],
        pulumi.decodeBool,
      ),
    );
  }
}
