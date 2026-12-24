// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitoring_get_data_collection_endpoint_get_data_collection_endpoint_args_doc}
/// Arguments for getDataCollectionEndpoint.
/// {@endtemplate}
/// {@macro pulumi_monitoring_get_data_collection_endpoint_get_data_collection_endpoint_args_doc}
class const GetDataCollectionEndpointArgs({
  /// Specifies the name of the Data Collection Endpoint.
  required final pulumi.Input<String> name,

  /// Specifies the name of the resource group the Data Collection Endpoint is located in.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
