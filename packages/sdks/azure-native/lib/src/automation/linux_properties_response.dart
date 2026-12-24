// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Linux specific update configuration.
class const LinuxPropertiesResponse({
  /// packages excluded from the software update configuration.
  final pulumi.Input<List<String>?>? excludedPackageNameMasks,

  /// Update classifications included in the software update configuration.
  final pulumi.Input<String?>? includedPackageClassifications,

  /// packages included from the software update configuration.
  final pulumi.Input<List<String>?>? includedPackageNameMasks,

  /// Reboot setting for the software update configuration.
  final pulumi.Input<String?>? rebootSetting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedPackageNameMasks': ?excludedPackageNameMasks,
      'includedPackageClassifications': ?includedPackageClassifications,
      'includedPackageNameMasks': ?includedPackageNameMasks,
      'rebootSetting': ?rebootSetting,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedPackageNameMasks: pulumi.decodeOptionalInput(
        map['excludedPackageNameMasks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedPackageClassifications: pulumi.decodeOptionalInput(
        map['includedPackageClassifications'],
        pulumi.decodeString,
      ),
      includedPackageNameMasks: pulumi.decodeOptionalInput(
        map['includedPackageNameMasks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rebootSetting: pulumi.decodeOptionalInput(
        map['rebootSetting'],
        pulumi.decodeString,
      ),
    );
  }
}
