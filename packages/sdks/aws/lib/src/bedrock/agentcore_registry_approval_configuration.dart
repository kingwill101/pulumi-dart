// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreRegistryApprovalConfiguration({
  /// Whether to auto-approve registry records. When set to `true`, records are automatically approved upon creation. When set to `false` (the default), records require explicit approval.
  required final pulumi.Input<bool> autoApproval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'autoApproval': autoApproval};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoApproval: pulumi.decodeInput(map['autoApproval'], pulumi.decodeBool),
    );
  }
}
