// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_management_gateway_sku_properties.dart';
import 'backend_configuration.dart';

/// {@template pulumi_apimanagement_api_gateway_args_doc}
/// The set of arguments for ApiGateway.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_api_gateway_args_doc}
class const ApiGatewayArgs({
  /// Information regarding how the gateway should integrate with backend systems.
  final pulumi.Input<BackendConfiguration?>? backend,

  /// The name of the API Management gateway.
  final pulumi.Input<String?>? gatewayName,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// SKU properties of the API Management gateway.
  required final pulumi.Input<ApiManagementGatewaySkuProperties> sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The type of VPN in which API Management gateway needs to be configured in.
  final pulumi.Input<dynamic>? virtualNetworkType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backend':
          ?pulumi.Input.mapOptionalInputValue<
            BackendConfiguration,
            Map<String, dynamic>
          >(backend, (value) => value.toMap()),
      'gatewayName': ?gatewayName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sku':
          pulumi.Input.mapInputValue<
            ApiManagementGatewaySkuProperties,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
      'virtualNetworkType': ?virtualNetworkType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backend: pulumi.decodeOptionalObjectInput(
        map['backend'],
        BackendConfiguration.fromMap,
      ),
      gatewayName: pulumi.decodeOptionalInput(
        map['gatewayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(
        map['sku'],
        ApiManagementGatewaySkuProperties.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualNetworkType: pulumi.decodeOptionalInput(
        map['virtualNetworkType'],
        (value) => value,
      ),
    );
  }
}
