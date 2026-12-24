// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthomationRuleActionPlaybook({
  /// The ID of the Logic App that defines the playbook's logic.
  required final pulumi.Input<String> logicAppId,

  /// The execution order of this action.
  required final pulumi.Input<int> order,

  /// The ID of the Tenant that owns the playbook.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logicAppId': logicAppId,
      'order': order,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logicAppId: pulumi.decodeInput(map['logicAppId'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
