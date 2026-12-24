// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitor_get_data_collection_endpoint_args_doc}
/// Arguments for getDataCollectionEndpoint.
/// {@endtemplate}
/// {@macro pulumi_monitor_get_data_collection_endpoint_args_doc}
class const GetDataCollectionEndpointArgs({
  /// The name of the data collection endpoint. The name is case insensitive.
  required final pulumi.Input<String> dataCollectionEndpointName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCollectionEndpointName': dataCollectionEndpointName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCollectionEndpointName: pulumi.decodeInput(
        map['dataCollectionEndpointName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
