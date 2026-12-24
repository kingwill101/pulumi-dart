// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of an Arc addon
class const AddonArcPropertiesResponse({
  /// Addon type
  /// Expected value is 'Arc'.
  required final pulumi.Input<String> addonType,

  /// The state of the addon provisioning
  required final pulumi.Input<String> provisioningState,

  /// The VMware vCenter resource ID
  final pulumi.Input<String?>? vCenter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonType': addonType,
      'provisioningState': provisioningState,
      'vCenter': ?vCenter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonType: pulumi.decodeInput(map['addonType'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      vCenter: pulumi.decodeOptionalInput(map['vCenter'], pulumi.decodeString),
    );
  }
}
