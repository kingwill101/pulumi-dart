// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'collaboration_data_encryption_metadata.dart';
import 'collaboration_member.dart';

/// Input properties used for looking up and filtering Collaboration resources.
class const CollaborationState({
  /// Analytics engine used by the collaboration. Valid values are `CLEAN_ROOMS_SQL` (deprecated) and `SPARK`.
  final pulumi.Input<String?>? analyticsEngine,

  /// ARN of the collaboration.
  final pulumi.Input<String?>? arn,

  /// Date and time the collaboration was created.
  final pulumi.Input<String?>? createTime,

  /// Name for the member record for the collaboration creator.
  final pulumi.Input<String?>? creatorDisplayName,

  /// List of member abilities for the creator of the collaboration. Valid values [may be found here](https://docs.aws.amazon.com/clean-rooms/latest/apireference/API_CreateCollaboration.html#API-CreateCollaboration-request-creatorMemberAbilities).
  final pulumi.Input<List<String>?>? creatorMemberAbilities,

  /// Collection of settings which determine how the [c3r client](https://docs.aws.amazon.com/clean-rooms/latest/userguide/crypto-computing.html) will encrypt data for use within this collaboration. See below.
  final pulumi.Input<CollaborationDataEncryptionMetadata?>?
  dataEncryptionMetadata,

  /// Description for a collaboration.
  final pulumi.Input<String?>? description,

  /// Additional members of the collaboration which will be invited to join the collaboration. See below.
  final pulumi.Input<List<CollaborationMember>?>? members,

  /// Name of the collaboration.  Collaboration names do not need to be unique.
  final pulumi.Input<String?>? name,

  /// Whether members of the collaboration can enable query logs within their own memberships. Valid values [may be found here](https://docs.aws.amazon.com/clean-rooms/latest/apireference/API_CreateCollaboration.html#API-CreateCollaboration-request-queryLogStatus).
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? queryLogStatus,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key value pairs which tag the collaboration.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Date and time the collaboration was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticsEngine': ?analyticsEngine,
      'arn': ?arn,
      'createTime': ?createTime,
      'creatorDisplayName': ?creatorDisplayName,
      'creatorMemberAbilities': ?creatorMemberAbilities,
      'dataEncryptionMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            CollaborationDataEncryptionMetadata,
            Map<String, dynamic>
          >(dataEncryptionMetadata, (value) => value.toMap()),
      'description': ?description,
      'members':
          ?pulumi.Input.mapOptionalInputValue<
            List<CollaborationMember>,
            List<Map<String, dynamic>>
          >(
            members,
            (value) =>
                pulumi.Input.encodeList<
                  CollaborationMember,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'queryLogStatus': ?queryLogStatus,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyticsEngine: pulumi.decodeOptionalInput(
        map['analyticsEngine'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      creatorDisplayName: pulumi.decodeOptionalInput(
        map['creatorDisplayName'],
        pulumi.decodeString,
      ),
      creatorMemberAbilities: pulumi.decodeOptionalInput(
        map['creatorMemberAbilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataEncryptionMetadata: pulumi.decodeOptionalObjectInput(
        map['dataEncryptionMetadata'],
        CollaborationDataEncryptionMetadata.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      members: pulumi.decodeOptionalInput(
        map['members'],
        (value) => pulumi.decodeObjectList(value, CollaborationMember.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      queryLogStatus: pulumi.decodeOptionalInput(
        map['queryLogStatus'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
