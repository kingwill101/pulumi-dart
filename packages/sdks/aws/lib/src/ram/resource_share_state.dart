// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_share_resource_share_configuration.dart';

/// Input properties used for looking up and filtering ResourceShare resources.
class const ResourceShareState({
  /// Whether principals outside your organization can be associated with a resource share.
  final pulumi.Input<bool?>? allowExternalPrincipals,

  /// ARN of the resource share.
  final pulumi.Input<String?>? arn,

  /// Name of the resource share.
  final pulumi.Input<String?>? name,

  /// ARNs of the RAM permission to associate with the resource share. If you do not specify an ARN for the permission, RAM automatically attaches the default version of the permission for each resource type. You can associate only one permission with each resource type included in the resource share.
  final pulumi.Input<List<String>?>? permissionArns,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for the resource share. See `resourceShareConfiguration` Block for details.
  final pulumi.Input<ResourceShareResourceShareConfiguration?>?
  resourceShareConfiguration,

  /// Map of tags to assign to the resource share. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowExternalPrincipals': ?allowExternalPrincipals,
      'arn': ?arn,
      'name': ?name,
      'permissionArns': ?permissionArns,
      'region': ?region,
      'resourceShareConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceShareResourceShareConfiguration,
            Map<String, dynamic>
          >(resourceShareConfiguration, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowExternalPrincipals: pulumi.decodeOptionalInput(
        map['allowExternalPrincipals'],
        pulumi.decodeBool,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permissionArns: pulumi.decodeOptionalInput(
        map['permissionArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceShareConfiguration: pulumi.decodeOptionalObjectInput(
        map['resourceShareConfiguration'],
        ResourceShareResourceShareConfiguration.fromMap,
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
