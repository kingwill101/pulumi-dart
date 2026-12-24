// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_get_api_gateway_hostname_binding_args_doc}
/// Arguments for getApiGatewayHostnameBinding.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_get_api_gateway_hostname_binding_args_doc}
class const GetApiGatewayHostnameBindingArgs({
  /// The name of the API Management gateway.
  required final pulumi.Input<String> gatewayName,

  /// Gateway hostname binding identifier. Must be unique in the scope of parent Gateway entity.
  required final pulumi.Input<String> hostnameBindingName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gatewayName': gatewayName,
      'hostnameBindingName': hostnameBindingName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayName: pulumi.decodeInput(map['gatewayName'], pulumi.decodeString),
      hostnameBindingName: pulumi.decodeInput(
        map['hostnameBindingName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
