// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_dsc_node_configuration_dsc_node_configuration_args_doc}
/// The set of arguments for DscNodeConfiguration.
/// {@endtemplate}
/// {@macro pulumi_automation_dsc_node_configuration_dsc_node_configuration_args_doc}
class const DscNodeConfigurationArgs({
  /// The name of the automation account in which the DSC Node Configuration is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> automationAccountName,

  /// The PowerShell DSC Node Configuration (mof content).
  required final pulumi.Input<String> contentEmbedded,

  /// Specifies the name of the DSC Node Configuration. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which the DSC Node Configuration is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'contentEmbedded': contentEmbedded,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      contentEmbedded: pulumi.decodeInput(
        map['contentEmbedded'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
