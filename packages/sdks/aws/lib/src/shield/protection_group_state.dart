// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ProtectionGroup resources.
class const ProtectionGroupState({
  /// Defines how AWS Shield combines resource data for the group in order to detect, mitigate, and report events.
  final pulumi.Input<String?>? aggregation,

  /// ARNs of the resources to include in the protection group. You must set this when you set `pattern` to ARBITRARY and you must not set it for any other `pattern` setting.
  final pulumi.Input<List<String>?>? members,

  /// The criteria to use to choose the protected resources for inclusion in the group.
  final pulumi.Input<String?>? pattern,

  /// ARN of the protection group.
  final pulumi.Input<String?>? protectionGroupArn,

  /// The name of the protection group.
  final pulumi.Input<String?>? protectionGroupId,

  /// The resource type to include in the protection group. You must set this when you set `pattern` to BY_RESOURCE_TYPE and you must not set it for any other `pattern` setting.
  final pulumi.Input<String?>? resourceType,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregation': ?aggregation,
      'members': ?members,
      'pattern': ?pattern,
      'protectionGroupArn': ?protectionGroupArn,
      'protectionGroupId': ?protectionGroupId,
      'resourceType': ?resourceType,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregation: pulumi.decodeOptionalInput(
        map['aggregation'],
        pulumi.decodeString,
      ),
      members: pulumi.decodeOptionalInput(
        map['members'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pattern: pulumi.decodeOptionalInput(map['pattern'], pulumi.decodeString),
      protectionGroupArn: pulumi.decodeOptionalInput(
        map['protectionGroupArn'],
        pulumi.decodeString,
      ),
      protectionGroupId: pulumi.decodeOptionalInput(
        map['protectionGroupId'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
