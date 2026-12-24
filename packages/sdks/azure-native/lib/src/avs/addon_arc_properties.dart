// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of an Arc addon
class const AddonArcProperties({
  /// Addon type
  /// Expected value is 'Arc'.
  required final pulumi.Input<String> addonType,

  /// The VMware vCenter resource ID
  final pulumi.Input<String?>? vCenter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'addonType': addonType, 'vCenter': ?vCenter};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonType: pulumi.decodeInput(map['addonType'], pulumi.decodeString),
      vCenter: pulumi.decodeOptionalInput(map['vCenter'], pulumi.decodeString),
    );
  }
}
