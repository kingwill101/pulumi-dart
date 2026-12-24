// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The preview of the operations for creation
class const DryrunOperationPreviewResponse({
  /// The action defined by RBAC, refer https://docs.microsoft.com/azure/role-based-access-control/role-definitions#actions-format
  final pulumi.Input<String?>? action,

  /// The description of the operation
  final pulumi.Input<String?>? description,

  /// The operation name
  final pulumi.Input<String?>? name,

  /// The operation type
  final pulumi.Input<String?>? operationType,

  /// The scope of the operation, refer https://docs.microsoft.com/azure/role-based-access-control/scope-overview
  final pulumi.Input<String?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'description': ?description,
      'name': ?name,
      'operationType': ?operationType,
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      operationType: pulumi.decodeOptionalInput(
        map['operationType'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
    );
  }
}
