// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PartnerNamespaceInboundIpRule({
  /// The action to take when the rule is matched. The only possible value is `Allow`. Defaults to `Allow`.
  final pulumi.Input<String?>? action,

  /// The IP mask (CIDR) to match on.
  required final pulumi.Input<String> ipMask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': ?action, 'ipMask': ipMask};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      ipMask: pulumi.decodeInput(map['ipMask'], pulumi.decodeString),
    );
  }
}
