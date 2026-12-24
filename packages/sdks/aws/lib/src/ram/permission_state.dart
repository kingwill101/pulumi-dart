// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'permission_timeouts.dart';

/// Input properties used for looking up and filtering Permission resources.
class const PermissionState({
  /// ARN of the permission.
  final pulumi.Input<String?>? arn,

  /// Whether this is the default version of the managed permission.
  final pulumi.Input<bool?>? defaultVersion,

  /// Name of the customer managed permission. The name must be unique within the AWS Region.
  final pulumi.Input<String?>? name,

  /// String in JSON format string that contains the following elements of a resource-based policy: Effect, Action and Condition.
  final pulumi.Input<String?>? policyTemplate,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the resource type that this customer managed permission applies to. The format is `&lt;service-code&gt;:&lt;resource-type&gt;` and is not case sensitive.
  final pulumi.Input<String?>? resourceType,

  /// Current status of the permission.
  final pulumi.Input<String?>? status,

  /// Map of tags to assign to the resource share. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<PermissionTimeouts?>? timeouts,

  /// Version of the permission associated with this resource share.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'defaultVersion': ?defaultVersion,
      'name': ?name,
      'policyTemplate': ?policyTemplate,
      'region': ?region,
      'resourceType': ?resourceType,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            PermissionTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      defaultVersion: pulumi.decodeOptionalInput(
        map['defaultVersion'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyTemplate: pulumi.decodeOptionalInput(
        map['policyTemplate'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        PermissionTimeouts.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
