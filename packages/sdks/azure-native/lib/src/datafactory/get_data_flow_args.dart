// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datafactory_get_data_flow_args_doc}
/// Arguments for getDataFlow.
/// {@endtemplate}
/// {@macro pulumi_datafactory_get_data_flow_args_doc}
class const GetDataFlowArgs({
  /// The data flow name.
  required final pulumi.Input<String> dataFlowName,

  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataFlowName': dataFlowName,
      'factoryName': factoryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataFlowName: pulumi.decodeInput(
        map['dataFlowName'],
        pulumi.decodeString,
      ),
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
