// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BudgetActionDefinitionScpActionDefinition({
  /// Policy ID attached.
  required final pulumi.Input<String> policyId,

  /// List of target IDs.
  required final pulumi.Input<List<String>> targetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policyId': policyId, 'targetIds': targetIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
      targetIds: pulumi.decodeInput(
        map['targetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
