// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'create_management_group_details.dart';

/// {@template pulumi_management_management_group_args_doc}
/// The set of arguments for ManagementGroup.
/// {@endtemplate}
/// {@macro pulumi_management_management_group_args_doc}
class const ManagementGroupArgs({
  /// The details of a management group used during creation.
  final pulumi.Input<CreateManagementGroupDetails?>? details,

  /// The friendly name of the management group. If no value is passed then this  field will be set to the groupId.
  final pulumi.Input<String?>? displayName,

  /// Management Group ID.
  final pulumi.Input<String?>? groupId,

  /// The name of the management group. For example, 00000000-0000-0000-0000-000000000000
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            CreateManagementGroupDetails,
            Map<String, dynamic>
          >(details, (value) => value.toMap()),
      'displayName': ?displayName,
      'groupId': ?groupId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeOptionalObjectInput(
        map['details'],
        CreateManagementGroupDetails.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
