// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'provisioning_template_pre_provisioning_hook.dart';

/// Input properties used for looking up and filtering ProvisioningTemplate resources.
class const ProvisioningTemplateState({
  /// The ARN that identifies the provisioning template.
  final pulumi.Input<String?>? arn,

  /// The default version of the fleet provisioning template.
  final pulumi.Input<int?>? defaultVersionId,

  /// The description of the fleet provisioning template.
  final pulumi.Input<String?>? description,

  /// True to enable the fleet provisioning template, otherwise false.
  final pulumi.Input<bool?>? enabled,

  /// The name of the fleet provisioning template.
  final pulumi.Input<String?>? name,

  /// Creates a pre-provisioning hook template. Details below.
  final pulumi.Input<ProvisioningTemplatePreProvisioningHook?>?
  preProvisioningHook,

  /// The role ARN for the role associated with the fleet provisioning template. This IoT role grants permission to provision a device.
  final pulumi.Input<String?>? provisioningRoleArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The JSON formatted contents of the fleet provisioning template.
  final pulumi.Input<String?>? templateBody,

  /// The type you define in a provisioning template.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'defaultVersionId': ?defaultVersionId,
      'description': ?description,
      'enabled': ?enabled,
      'name': ?name,
      'preProvisioningHook':
          ?pulumi.Input.mapOptionalInputValue<
            ProvisioningTemplatePreProvisioningHook,
            Map<String, dynamic>
          >(preProvisioningHook, (value) => value.toMap()),
      'provisioningRoleArn': ?provisioningRoleArn,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'templateBody': ?templateBody,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      defaultVersionId: pulumi.decodeOptionalInput(
        map['defaultVersionId'],
        pulumi.decodeInt,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      preProvisioningHook: pulumi.decodeOptionalObjectInput(
        map['preProvisioningHook'],
        ProvisioningTemplatePreProvisioningHook.fromMap,
      ),
      provisioningRoleArn: pulumi.decodeOptionalInput(
        map['provisioningRoleArn'],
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
      templateBody: pulumi.decodeOptionalInput(
        map['templateBody'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
