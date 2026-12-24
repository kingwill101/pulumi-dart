// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridnetwork_get_network_function_args_doc}
/// Arguments for getNetworkFunction.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_get_network_function_args_doc}
class const GetNetworkFunctionArgs({
  /// The name of the network function resource.
  required final pulumi.Input<String> networkFunctionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkFunctionName': networkFunctionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkFunctionName: pulumi.decodeInput(
        map['networkFunctionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
