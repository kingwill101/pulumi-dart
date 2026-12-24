// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The response from the List namespace operation.
class const NWRuleSetIpRulesResponse({
  /// The IP Filter Action
  final pulumi.Input<String?>? action,

  /// IP Mask
  final pulumi.Input<String?>? ipMask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': ?action, 'ipMask': ?ipMask};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      ipMask: pulumi.decodeOptionalInput(map['ipMask'], pulumi.decodeString),
    );
  }
}
