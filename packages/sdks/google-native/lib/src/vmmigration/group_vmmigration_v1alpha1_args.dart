// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_migration_target_type_vmmigration_v1alpha1.dart';

/// {@template pulumi_vmmigration_v1alpha1_group_vmmigration_v1alpha1_args_doc}
/// The set of arguments for Group.
/// {@endtemplate}
/// {@macro pulumi_vmmigration_v1alpha1_group_vmmigration_v1alpha1_args_doc}
class const GroupVmmigrationV1alpha1Args({
  /// User-provided description of the group.
  final pulumi.Input<String?>? description,

  /// Display name is a user defined name for this group which can be updated.
  final pulumi.Input<String?>? displayName,

  /// Required. The group identifier.
  required final pulumi.Input<String> groupId,
  final pulumi.Input<String?>? location,

  /// Immutable. The target type of this group.
  final pulumi.Input<GroupMigrationTargetTypeVmmigrationV1alpha1?>?
  migrationTargetType,
  final pulumi.Input<String?>? project,

  /// A request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'groupId': groupId,
      'location': ?location,
      'migrationTargetType':
          ?pulumi.Input.mapOptionalInputValue<
            GroupMigrationTargetTypeVmmigrationV1alpha1,
            String
          >(migrationTargetType, (value) => value.wireValue),
      'project': ?project,
      'requestId': ?requestId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      migrationTargetType: pulumi.decodeEnumOptionalInput(
        map['migrationTargetType'],
        GroupMigrationTargetTypeVmmigrationV1alpha1.fromValue,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
    );
  }
}
