// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_sse_configuration.dart';

/// Input properties used for looking up and filtering Group resources.
class const GroupState({
  /// Timestamp when the access group was created.
  final pulumi.Input<String?>? creationTime,

  /// Timestamp when the access group was deleted.
  final pulumi.Input<String?>? deletionTime,

  /// Description of the verified access group.
  final pulumi.Input<String?>? description,

  /// Timestamp when the access group was last updated.
  final pulumi.Input<String?>? lastUpdatedTime,

  /// AWS account number owning this resource.
  final pulumi.Input<String?>? owner,

  /// Policy document that is associated with this resource.
  final pulumi.Input<String?>? policyDocument,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block to use KMS keys for server-side encryption. See below.
  final pulumi.Input<GroupSseConfiguration?>? sseConfiguration,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ARN of this verified access group.
  final pulumi.Input<String?>? verifiedaccessGroupArn,

  /// ID of this verified access group.
  final pulumi.Input<String?>? verifiedaccessGroupId,

  /// ID of the verified access instance this group is associated with.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? verifiedaccessInstanceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTime': ?creationTime,
      'deletionTime': ?deletionTime,
      'description': ?description,
      'lastUpdatedTime': ?lastUpdatedTime,
      'owner': ?owner,
      'policyDocument': ?policyDocument,
      'region': ?region,
      'sseConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            GroupSseConfiguration,
            Map<String, dynamic>
          >(sseConfiguration, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'verifiedaccessGroupArn': ?verifiedaccessGroupArn,
      'verifiedaccessGroupId': ?verifiedaccessGroupId,
      'verifiedaccessInstanceId': ?verifiedaccessInstanceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      deletionTime: pulumi.decodeOptionalInput(
        map['deletionTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      lastUpdatedTime: pulumi.decodeOptionalInput(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      policyDocument: pulumi.decodeOptionalInput(
        map['policyDocument'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sseConfiguration: pulumi.decodeOptionalObjectInput(
        map['sseConfiguration'],
        GroupSseConfiguration.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      verifiedaccessGroupArn: pulumi.decodeOptionalInput(
        map['verifiedaccessGroupArn'],
        pulumi.decodeString,
      ),
      verifiedaccessGroupId: pulumi.decodeOptionalInput(
        map['verifiedaccessGroupId'],
        pulumi.decodeString,
      ),
      verifiedaccessInstanceId: pulumi.decodeOptionalInput(
        map['verifiedaccessInstanceId'],
        pulumi.decodeString,
      ),
    );
  }
}
