// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'template_permission.dart';
import 'template_source_entity.dart';

/// {@template pulumi_quicksight_template_template_args_doc}
/// The set of arguments for Template.
/// {@endtemplate}
/// {@macro pulumi_quicksight_template_template_args_doc}
class const TemplateArgs({
  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Display name for the template.
  final pulumi.Input<String?>? name,

  /// Set of resource permissions on the template. Maximum of 64 items. See `permissions` Block.
  final pulumi.Input<List<TemplatePermission>?>? permissions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Entity that you are using as a source when you create the template (analysis or template). Only one of `definition` or `sourceEntity` should be configured. See `sourceEntity` Block.
  final pulumi.Input<TemplateSourceEntity?>? sourceEntity,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Identifier for the template.
  required final pulumi.Input<String> templateId,

  /// Description of the current template version being created/updated.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> versionDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': ?awsAccountId,
      'name': ?name,
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<TemplatePermission>,
            List<Map<String, dynamic>>
          >(
            permissions,
            (value) =>
                pulumi.Input.encodeList<
                  TemplatePermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'sourceEntity':
          ?pulumi.Input.mapOptionalInputValue<
            TemplateSourceEntity,
            Map<String, dynamic>
          >(sourceEntity, (value) => value.toMap()),
      'tags': ?tags,
      'templateId': templateId,
      'versionDescription': versionDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeObjectList(value, TemplatePermission.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceEntity: pulumi.decodeOptionalObjectInput(
        map['sourceEntity'],
        TemplateSourceEntity.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templateId: pulumi.decodeInput(map['templateId'], pulumi.decodeString),
      versionDescription: pulumi.decodeInput(
        map['versionDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
