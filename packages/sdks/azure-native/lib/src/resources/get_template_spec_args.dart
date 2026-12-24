// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resources_get_template_spec_args_doc}
/// Arguments for getTemplateSpec.
/// {@endtemplate}
/// {@macro pulumi_resources_get_template_spec_args_doc}
class const GetTemplateSpecArgs({
  /// Allows for expansion of additional Template Spec details in the response. Optional.
  final pulumi.Input<String?>? expand,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the Template Spec.
  required final pulumi.Input<String> templateSpecName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'resourceGroupName': resourceGroupName,
      'templateSpecName': templateSpecName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      templateSpecName: pulumi.decodeInput(
        map['templateSpecName'],
        pulumi.decodeString,
      ),
    );
  }
}
