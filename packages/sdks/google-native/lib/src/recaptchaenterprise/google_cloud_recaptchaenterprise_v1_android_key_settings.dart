// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings specific to keys that can be used by Android apps.
class const GoogleCloudRecaptchaenterpriseV1AndroidKeySettings({
  /// Optional. If set to true, allowed_package_names are not enforced.
  final pulumi.Input<bool?>? allowAllPackageNames,

  /// Optional. Android package names of apps allowed to use the key. Example: 'com.companyname.appname'
  final pulumi.Input<List<String>?>? allowedPackageNames,

  /// Optional. Set to true for keys that are used in an Android application that is available for download in app stores in addition to the Google Play Store.
  final pulumi.Input<bool?>? supportNonGoogleAppStoreDistribution,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAllPackageNames': ?allowAllPackageNames,
      'allowedPackageNames': ?allowedPackageNames,
      'supportNonGoogleAppStoreDistribution':
          ?supportNonGoogleAppStoreDistribution,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAllPackageNames: pulumi.decodeOptionalInput(
        map['allowAllPackageNames'],
        pulumi.decodeBool,
      ),
      allowedPackageNames: pulumi.decodeOptionalInput(
        map['allowedPackageNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportNonGoogleAppStoreDistribution: pulumi.decodeOptionalInput(
        map['supportNonGoogleAppStoreDistribution'],
        pulumi.decodeBool,
      ),
    );
  }
}
