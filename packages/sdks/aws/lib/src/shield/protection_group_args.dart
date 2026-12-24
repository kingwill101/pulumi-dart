// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_shield_protection_group_protection_group_args_doc}
/// The set of arguments for ProtectionGroup.
/// {@endtemplate}
/// {@macro pulumi_shield_protection_group_protection_group_args_doc}
class const ProtectionGroupArgs({
  /// Defines how AWS Shield combines resource data for the group in order to detect, mitigate, and report events.
  required final pulumi.Input<String> aggregation,

  /// ARNs of the resources to include in the protection group. You must set this when you set `pattern` to ARBITRARY and you must not set it for any other `pattern` setting.
  final pulumi.Input<List<String>?>? members,

  /// The criteria to use to choose the protected resources for inclusion in the group.
  required final pulumi.Input<String> pattern,

  /// The name of the protection group.
  required final pulumi.Input<String> protectionGroupId,

  /// The resource type to include in the protection group. You must set this when you set `pattern` to BY_RESOURCE_TYPE and you must not set it for any other `pattern` setting.
  final pulumi.Input<String?>? resourceType,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregation': aggregation,
      'members': ?members,
      'pattern': pattern,
      'protectionGroupId': protectionGroupId,
      'resourceType': ?resourceType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregation: pulumi.decodeInput(map['aggregation'], pulumi.decodeString),
      members: pulumi.decodeOptionalInput(
        map['members'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pattern: pulumi.decodeInput(map['pattern'], pulumi.decodeString),
      protectionGroupId: pulumi.decodeInput(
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
    );
  }
}
