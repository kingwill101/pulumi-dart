// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of an HCX addon
class const AddonHcxPropertiesResponse({
  /// Addon type
  /// Expected value is 'HCX'.
  required final pulumi.Input<String> addonType,

  /// The HCX offer, example VMware MaaS Cloud Provider (Enterprise)
  required final pulumi.Input<String> offer,

  /// The state of the addon provisioning
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonType': addonType,
      'offer': offer,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonType: pulumi.decodeInput(map['addonType'], pulumi.decodeString),
      offer: pulumi.decodeInput(map['offer'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
