// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Supported OS upgrade versions.
class const OSUpgradeSupportedVersionsResponse({
  /// The source OS version name.
  required final pulumi.Input<String> supportedSourceOsVersion,

  /// The target OS version names.
  required final pulumi.Input<List<String>> supportedTargetOsVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'supportedSourceOsVersion': supportedSourceOsVersion,
      'supportedTargetOsVersions': supportedTargetOsVersions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      supportedSourceOsVersion: pulumi.decodeInput(
        map['supportedSourceOsVersion'],
        pulumi.decodeString,
      ),
      supportedTargetOsVersions: pulumi.decodeInput(
        map['supportedTargetOsVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
