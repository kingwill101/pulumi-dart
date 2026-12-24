// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_hostname_binding_key_vault.dart';

/// {@template pulumi_apimanagement_api_gateway_hostname_binding_args_doc}
/// The set of arguments for ApiGatewayHostnameBinding.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_api_gateway_hostname_binding_args_doc}
class const ApiGatewayHostnameBindingArgs({
  /// The name of the API Management gateway.
  required final pulumi.Input<String> gatewayName,

  /// The default hostname of the data-plane gateway.
  required final pulumi.Input<String> hostname,

  /// Gateway hostname binding identifier. Must be unique in the scope of parent Gateway entity.
  final pulumi.Input<String?>? hostnameBindingName,

  /// The link to the API Management service workspace.
  required final pulumi.Input<GatewayHostnameBindingKeyVault> keyVault,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gatewayName': gatewayName,
      'hostname': hostname,
      'hostnameBindingName': ?hostnameBindingName,
      'keyVault':
          pulumi.Input.mapInputValue<
            GatewayHostnameBindingKeyVault,
            Map<String, dynamic>
          >(keyVault, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayName: pulumi.decodeInput(map['gatewayName'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      hostnameBindingName: pulumi.decodeOptionalInput(
        map['hostnameBindingName'],
        pulumi.decodeString,
      ),
      keyVault: pulumi.decodeObjectInput(
        map['keyVault'],
        GatewayHostnameBindingKeyVault.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
