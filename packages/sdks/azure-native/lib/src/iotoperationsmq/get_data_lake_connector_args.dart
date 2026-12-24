// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iotoperationsmq_get_data_lake_connector_args_doc}
/// Arguments for getDataLakeConnector.
/// {@endtemplate}
/// {@macro pulumi_iotoperationsmq_get_data_lake_connector_args_doc}
class const GetDataLakeConnectorArgs({
  /// Name of MQ dataLakeConnector resource
  required final pulumi.Input<String> dataLakeConnectorName,

  /// Name of MQ resource
  required final pulumi.Input<String> mqName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataLakeConnectorName': dataLakeConnectorName,
      'mqName': mqName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataLakeConnectorName: pulumi.decodeInput(
        map['dataLakeConnectorName'],
        pulumi.decodeString,
      ),
      mqName: pulumi.decodeInput(map['mqName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
