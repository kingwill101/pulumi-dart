// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_external_id.dart';

/// Input properties used for looking up and filtering Group resources.
class const GroupState({
  /// ARN of the Group.
  final pulumi.Input<String?>? arn,

  /// A string containing the description of the group.
  final pulumi.Input<String?>? description,

  /// A string containing the name of the group. This value is commonly displayed when the group is referenced.
  final pulumi.Input<String?>? displayName,

  /// A list of external IDs that contains the identifiers issued to this resource by an external identity provider. See External IDs below.
  final pulumi.Input<List<GroupExternalId>?>? externalIds,

  /// The identifier of the newly created group in the identity store.
  final pulumi.Input<String?>? groupId,

  /// The globally unique identifier for the identity store.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? identityStoreId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'displayName': ?displayName,
      'externalIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupExternalId>,
            List<Map<String, dynamic>>
          >(
            externalIds,
            (value) =>
                pulumi.Input.encodeList<GroupExternalId, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'groupId': ?groupId,
      'identityStoreId': ?identityStoreId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      externalIds: pulumi.decodeOptionalInput(
        map['externalIds'],
        (value) => pulumi.decodeObjectList(value, GroupExternalId.fromMap),
      ),
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      identityStoreId: pulumi.decodeOptionalInput(
        map['identityStoreId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
