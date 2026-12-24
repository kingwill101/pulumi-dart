// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_api_gateway_config_connection_args_doc}
/// The set of arguments for ApiGatewayConfigConnection.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_api_gateway_config_connection_args_doc}
class const ApiGatewayConfigConnectionArgs({
  /// The name of the API Management gateway config connection.
  final pulumi.Input<String?>? configConnectionName,

  /// The name of the API Management gateway.
  required final pulumi.Input<String> gatewayName,

  /// The hostnames of the data-plane gateway to which requests can be sent.
  final pulumi.Input<List<String>?>? hostnames,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The link to the API Management service workspace.
  final pulumi.Input<String?>? sourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configConnectionName': ?configConnectionName,
      'gatewayName': gatewayName,
      'hostnames': ?hostnames,
      'resourceGroupName': resourceGroupName,
      'sourceId': ?sourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configConnectionName: pulumi.decodeOptionalInput(
        map['configConnectionName'],
        pulumi.decodeString,
      ),
      gatewayName: pulumi.decodeInput(map['gatewayName'], pulumi.decodeString),
      hostnames: pulumi.decodeOptionalInput(
        map['hostnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceId: pulumi.decodeOptionalInput(
        map['sourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
