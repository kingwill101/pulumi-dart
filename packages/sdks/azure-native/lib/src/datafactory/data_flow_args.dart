// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datafactory_data_flow_args_doc}
/// The set of arguments for DataFlow.
/// {@endtemplate}
/// {@macro pulumi_datafactory_data_flow_args_doc}
class const DataFlowArgs({
  /// The data flow name.
  final pulumi.Input<String?>? dataFlowName,

  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// Data flow properties.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataFlowName': ?dataFlowName,
      'factoryName': factoryName,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataFlowName: pulumi.decodeOptionalInput(
        map['dataFlowName'],
        pulumi.decodeString,
      ),
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
