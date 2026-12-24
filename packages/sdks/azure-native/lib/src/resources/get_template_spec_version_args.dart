// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resources_get_template_spec_version_args_doc}
/// Arguments for getTemplateSpecVersion.
/// {@endtemplate}
/// {@macro pulumi_resources_get_template_spec_version_args_doc}
class const GetTemplateSpecVersionArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the Template Spec.
  required final pulumi.Input<String> templateSpecName,

  /// The version of the Template Spec.
  required final pulumi.Input<String> templateSpecVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'templateSpecName': templateSpecName,
      'templateSpecVersion': templateSpecVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      templateSpecName: pulumi.decodeInput(
        map['templateSpecName'],
        pulumi.decodeString,
      ),
      templateSpecVersion: pulumi.decodeInput(
        map['templateSpecVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
