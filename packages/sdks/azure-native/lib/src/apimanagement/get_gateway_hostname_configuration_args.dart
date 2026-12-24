// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_get_gateway_hostname_configuration_args_doc}
/// Arguments for getGatewayHostnameConfiguration.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_get_gateway_hostname_configuration_args_doc}
class const GetGatewayHostnameConfigurationArgs({
  /// Gateway entity identifier. Must be unique in the current API Management service instance. Must not have value 'managed'
  required final pulumi.Input<String> gatewayId,

  /// Gateway hostname configuration identifier. Must be unique in the scope of parent Gateway entity.
  required final pulumi.Input<String> hcId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gatewayId': gatewayId,
      'hcId': hcId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayId: pulumi.decodeInput(map['gatewayId'], pulumi.decodeString),
      hcId: pulumi.decodeInput(map['hcId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
