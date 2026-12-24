// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_get_gateway_host_name_configuration_get_gateway_host_name_configuration_args_doc}
/// Arguments for getGatewayHostNameConfiguration.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_get_gateway_host_name_configuration_get_gateway_host_name_configuration_args_doc}
class const GetGatewayHostNameConfigurationArgs({
  /// The ID of the API Management Service.
  required final pulumi.Input<String> apiManagementId,

  /// The name of the API Management Gateway.
  /// *
  required final pulumi.Input<String> gatewayName,

  /// The name of the API Management Gateway Host Name Configuration.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementId': apiManagementId,
      'gatewayName': gatewayName,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementId: pulumi.decodeInput(
        map['apiManagementId'],
        pulumi.decodeString,
      ),
      gatewayName: pulumi.decodeInput(map['gatewayName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
