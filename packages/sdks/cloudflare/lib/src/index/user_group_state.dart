// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_group_policy.dart';

/// Input properties used for looking up and filtering UserGroup resources.
class const UserGroupState({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// Timestamp for the creation of the user group
  final pulumi.Input<String?>? createdOn,

  /// Last time the user group was modified.
  final pulumi.Input<String?>? modifiedOn,

  /// Name of the User group.
  final pulumi.Input<String?>? name,

  /// Policies attached to the User group
  final pulumi.Input<List<UserGroupPolicy>?>? policies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdOn': ?createdOn,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserGroupPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<UserGroupPolicy, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(value, UserGroupPolicy.fromMap),
      ),
    );
  }
}
