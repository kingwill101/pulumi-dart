// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridconnectivity_list_endpoint_ingress_gateway_credentials_args_doc}
/// Arguments for listEndpointIngressGatewayCredentials.
/// {@endtemplate}
/// {@macro pulumi_hybridconnectivity_list_endpoint_ingress_gateway_credentials_args_doc}
class const ListEndpointIngressGatewayCredentialsArgs({
  /// The endpoint name.
  required final pulumi.Input<String> endpointName,

  /// The is how long the endpoint access token is valid (in seconds).
  final pulumi.Input<int?>? expiresin,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,

  /// The name of the service. If not provided, the request will by pass the generation of service configuration token.
  final pulumi.Input<dynamic>? serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointName': endpointName,
      'expiresin': ?expiresin,
      'resourceUri': resourceUri,
      'serviceName': ?serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointName: pulumi.decodeInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      expiresin: pulumi.decodeOptionalInput(map['expiresin'], pulumi.decodeInt),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        (value) => value,
      ),
    );
  }
}
