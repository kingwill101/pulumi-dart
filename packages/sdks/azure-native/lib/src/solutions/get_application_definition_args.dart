// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_solutions_get_application_definition_args_doc}
/// Arguments for getApplicationDefinition.
/// {@endtemplate}
/// {@macro pulumi_solutions_get_application_definition_args_doc}
class const GetApplicationDefinitionArgs({
  /// The name of the managed application definition.
  required final pulumi.Input<String> applicationDefinitionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationDefinitionName': applicationDefinitionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationDefinitionName: pulumi.decodeInput(
        map['applicationDefinitionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
