// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_edge_get_config_template_args_doc}
/// Arguments for getConfigTemplate.
/// {@endtemplate}
/// {@macro pulumi_edge_get_config_template_args_doc}
class const GetConfigTemplateArgs({
  /// The name of the ConfigTemplate
  required final pulumi.Input<String> configTemplateName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configTemplateName': configTemplateName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configTemplateName: pulumi.decodeInput(
        map['configTemplateName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
