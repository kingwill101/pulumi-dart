// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Deny assignment permissions.
class const DenyAssignmentPermissionResponse({
  /// Actions to which the deny assignment does not grant access.
  final pulumi.Input<List<String>?>? actions,

  /// The conditions on the Deny assignment permission. This limits the resources it applies to.
  final pulumi.Input<String?>? condition,

  /// Version of the condition.
  final pulumi.Input<String?>? conditionVersion,

  /// Data actions to which the deny assignment does not grant access.
  final pulumi.Input<List<String>?>? dataActions,

  /// Actions to exclude from that the deny assignment does not grant access.
  final pulumi.Input<List<String>?>? notActions,

  /// Data actions to exclude from that the deny assignment does not grant access.
  final pulumi.Input<List<String>?>? notDataActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions,
      'condition': ?condition,
      'conditionVersion': ?conditionVersion,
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
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      conditionVersion: pulumi.decodeOptionalInput(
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
