// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datafactory_get_global_parameter_args_doc}
/// Arguments for getGlobalParameter.
/// {@endtemplate}
/// {@macro pulumi_datafactory_get_global_parameter_args_doc}
class const GetGlobalParameterArgs({
  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// The global parameter name.
  required final pulumi.Input<String> globalParameterName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'factoryName': factoryName,
      'globalParameterName': globalParameterName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      globalParameterName: pulumi.decodeInput(
        map['globalParameterName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
