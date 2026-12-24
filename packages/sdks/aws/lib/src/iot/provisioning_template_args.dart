// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'provisioning_template_pre_provisioning_hook.dart';

/// {@template pulumi_iot_provisioning_template_provisioning_template_args_doc}
/// The set of arguments for ProvisioningTemplate.
/// {@endtemplate}
/// {@macro pulumi_iot_provisioning_template_provisioning_template_args_doc}
class const ProvisioningTemplateArgs({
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
  required final pulumi.Input<String> provisioningRoleArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The JSON formatted contents of the fleet provisioning template.
  required final pulumi.Input<String> templateBody,

  /// The type you define in a provisioning template.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'enabled': ?enabled,
      'name': ?name,
      'preProvisioningHook':
          ?pulumi.Input.mapOptionalInputValue<
            ProvisioningTemplatePreProvisioningHook,
            Map<String, dynamic>
          >(preProvisioningHook, (value) => value.toMap()),
      'provisioningRoleArn': provisioningRoleArn,
      'region': ?region,
      'tags': ?tags,
      'templateBody': templateBody,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      provisioningRoleArn: pulumi.decodeInput(
        map['provisioningRoleArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templateBody: pulumi.decodeInput(
        map['templateBody'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
