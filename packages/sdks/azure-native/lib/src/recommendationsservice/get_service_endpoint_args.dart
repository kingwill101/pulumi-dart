// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_recommendationsservice_get_service_endpoint_args_doc}
/// Arguments for getServiceEndpoint.
/// {@endtemplate}
/// {@macro pulumi_recommendationsservice_get_service_endpoint_args_doc}
class const GetServiceEndpointArgs({
  /// The name of the RecommendationsService Account resource.
  required final pulumi.Input<String> accountName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the ServiceEndpoint resource.
  required final pulumi.Input<String> serviceEndpointName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'resourceGroupName': resourceGroupName,
      'serviceEndpointName': serviceEndpointName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceEndpointName: pulumi.decodeInput(
        map['serviceEndpointName'],
        pulumi.decodeString,
      ),
    );
  }
}
