// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkspaceIdentity({
  /// A list of User Assigned Identity IDs assigned to this Machine Learning Workspace.
  required final pulumi.Input<List<String>> identityIds,

  /// The Principal ID of the System Assigned Managed Identity assigned to this Machine Learning Workspace.
  required final pulumi.Input<String> principalId,

  /// The Tenant ID of the System Assigned Managed Identity assigned to this Machine Learning Workspace.
  required final pulumi.Input<String> tenantId,

  /// The Type of Managed Identity assigned to this Machine Learning Workspace.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityIds': identityIds,
      'principalId': principalId,
      'tenantId': tenantId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityIds: pulumi.decodeInput(
        map['identityIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
