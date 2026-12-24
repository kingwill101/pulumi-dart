// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of an HCX addon
class const AddonHcxProperties({
  /// Addon type
  /// Expected value is 'HCX'.
  required final pulumi.Input<String> addonType,

  /// The HCX offer, example VMware MaaS Cloud Provider (Enterprise)
  required final pulumi.Input<String> offer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'addonType': addonType, 'offer': offer};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonType: pulumi.decodeInput(map['addonType'], pulumi.decodeString),
      offer: pulumi.decodeInput(map['offer'], pulumi.decodeString),
    );
  }
}
