// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Representation of a licence.
class const HypervLicenseResponse({
  /// Cost of a licence.
  required final pulumi.Input<double> licenseCost,

  /// HyperV licence type.
  required final pulumi.Input<String> licenseType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'licenseCost': licenseCost,
      'licenseType': licenseType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      licenseCost: pulumi.decodeInput(map['licenseCost'], pulumi.decodeNumber),
      licenseType: pulumi.decodeInput(map['licenseType'], pulumi.decodeString),
    );
  }
}
