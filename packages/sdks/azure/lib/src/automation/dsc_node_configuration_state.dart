// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DscNodeConfiguration resources.
class const DscNodeConfigurationState({
  /// The name of the automation account in which the DSC Node Configuration is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? automationAccountName,
  final pulumi.Input<String?>? configurationName,

  /// The PowerShell DSC Node Configuration (mof content).
  final pulumi.Input<String?>? contentEmbedded,

  /// Specifies the name of the DSC Node Configuration. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which the DSC Node Configuration is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': ?automationAccountName,
      'configurationName': ?configurationName,
      'contentEmbedded': ?contentEmbedded,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeOptionalInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      configurationName: pulumi.decodeOptionalInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      contentEmbedded: pulumi.decodeOptionalInput(
        map['contentEmbedded'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
