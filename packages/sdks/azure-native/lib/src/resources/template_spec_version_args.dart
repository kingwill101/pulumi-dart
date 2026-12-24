// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_template_artifact.dart';

/// {@template pulumi_resources_template_spec_version_args_doc}
/// The set of arguments for TemplateSpecVersion.
/// {@endtemplate}
/// {@macro pulumi_resources_template_spec_version_args_doc}
class const TemplateSpecVersionArgs({
  /// Template Spec version description.
  final pulumi.Input<String?>? description,

  /// An array of linked template artifacts.
  final pulumi.Input<List<LinkedTemplateArtifact>?>? linkedTemplates,

  /// The location of the Template Spec Version. It must match the location of the parent Template Spec.
  final pulumi.Input<String?>? location,

  /// The main Azure Resource Manager template content.
  final pulumi.Input<dynamic>? mainTemplate,

  /// The version metadata. Metadata is an open-ended object and is typically a collection of key-value pairs.
  final pulumi.Input<dynamic>? metadata,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Name of the Template Spec.
  required final pulumi.Input<String> templateSpecName,

  /// The version of the Template Spec.
  final pulumi.Input<String?>? templateSpecVersion,

  /// The Azure Resource Manager template UI definition content.
  final pulumi.Input<dynamic>? uiFormDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'linkedTemplates':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinkedTemplateArtifact>,
            List<Map<String, dynamic>>
          >(
            linkedTemplates,
            (value) =>
                pulumi.Input.encodeList<
                  LinkedTemplateArtifact,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'mainTemplate': ?mainTemplate,
      'metadata': ?metadata,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'templateSpecName': templateSpecName,
      'templateSpecVersion': ?templateSpecVersion,
      'uiFormDefinition': ?uiFormDefinition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      linkedTemplates: pulumi.decodeOptionalInput(
        map['linkedTemplates'],
        (value) =>
            pulumi.decodeObjectList(value, LinkedTemplateArtifact.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mainTemplate: pulumi.decodeOptionalInput(
        map['mainTemplate'],
        (value) => value,
      ),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templateSpecName: pulumi.decodeInput(
        map['templateSpecName'],
        pulumi.decodeString,
      ),
      templateSpecVersion: pulumi.decodeOptionalInput(
        map['templateSpecVersion'],
        pulumi.decodeString,
      ),
      uiFormDefinition: pulumi.decodeOptionalInput(
        map['uiFormDefinition'],
        (value) => value,
      ),
    );
  }
}
