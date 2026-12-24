// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ESU key
class const EsuKeyResponse({
  /// The current status of the license profile key. Represented by the same integer value that is presented on the machine itself when querying the license key status.
  final pulumi.Input<int?>? licenseStatus,

  /// SKU number.
  final pulumi.Input<String?>? sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'licenseStatus': ?licenseStatus, 'sku': ?sku};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      licenseStatus: pulumi.decodeOptionalInput(
        map['licenseStatus'],
        pulumi.decodeInt,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
    );
  }
}
