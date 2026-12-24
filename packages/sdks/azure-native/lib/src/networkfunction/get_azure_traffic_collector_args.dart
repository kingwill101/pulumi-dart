// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkfunction_get_azure_traffic_collector_args_doc}
/// Arguments for getAzureTrafficCollector.
/// {@endtemplate}
/// {@macro pulumi_networkfunction_get_azure_traffic_collector_args_doc}
class const GetAzureTrafficCollectorArgs({
  /// Azure Traffic Collector name
  required final pulumi.Input<String> azureTrafficCollectorName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureTrafficCollectorName': azureTrafficCollectorName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureTrafficCollectorName: pulumi.decodeInput(
        map['azureTrafficCollectorName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
