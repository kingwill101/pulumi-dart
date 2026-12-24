// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Role definition permissions.
class const PermissionResponse({
  /// Allowed actions.
  final pulumi.Input<List<String>?>? actions,

  /// The conditions on the role definition. This limits the resources it can be assigned to. e.g.: @Resource[Microsoft.Storage/storageAccounts/blobServices/containers:ContainerName] StringEqualsIgnoreCase 'foo_storage_container'
  required final pulumi.Input<String> condition,

  /// Version of the condition. Currently the only accepted value is '2.0'
  required final pulumi.Input<String> conditionVersion,

  /// Allowed Data actions.
  final pulumi.Input<List<String>?>? dataActions,

  /// Denied actions.
  final pulumi.Input<List<String>?>? notActions,

  /// Denied Data actions.
  final pulumi.Input<List<String>?>? notDataActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions,
      'condition': condition,
      'conditionVersion': conditionVersion,
      'dataActions': ?dataActions,
      'notActions': ?notActions,
      'notDataActions': ?notDataActions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      condition: pulumi.decodeInput(map['condition'], pulumi.decodeString),
      conditionVersion: pulumi.decodeInput(
        map['conditionVersion'],
        pulumi.decodeString,
      ),
      dataActions: pulumi.decodeOptionalInput(
        map['dataActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notActions: pulumi.decodeOptionalInput(
        map['notActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notDataActions: pulumi.decodeOptionalInput(
        map['notDataActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
