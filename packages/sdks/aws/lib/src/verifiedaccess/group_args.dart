// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_sse_configuration.dart';

/// {@template pulumi_verifiedaccess_group_group_args_doc}
/// The set of arguments for Group.
/// {@endtemplate}
/// {@macro pulumi_verifiedaccess_group_group_args_doc}
class const GroupArgs({
  /// Description of the verified access group.
  final pulumi.Input<String?>? description,

  /// Policy document that is associated with this resource.
  final pulumi.Input<String?>? policyDocument,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block to use KMS keys for server-side encryption. See below.
  final pulumi.Input<GroupSseConfiguration?>? sseConfiguration,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ID of the verified access instance this group is associated with.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> verifiedaccessInstanceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'policyDocument': ?policyDocument,
      'region': ?region,
      'sseConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            GroupSseConfiguration,
            Map<String, dynamic>
          >(sseConfiguration, (value) => value.toMap()),
      'tags': ?tags,
      'verifiedaccessInstanceId': verifiedaccessInstanceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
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
      verifiedaccessInstanceId: pulumi.decodeInput(
        map['verifiedaccessInstanceId'],
        pulumi.decodeString,
      ),
    );
  }
}
