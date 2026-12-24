// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_gateway_host_name_configuration_gateway_host_name_configuration_args_doc}
/// The set of arguments for GatewayHostNameConfiguration.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_gateway_host_name_configuration_gateway_host_name_configuration_args_doc}
class const GatewayHostNameConfigurationArgs({
  /// The ID of the API Management Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementId,

  /// The certificate ID to be used for TLS connection establishment.
  required final pulumi.Input<String> certificateId,

  /// The name of the API Management Gateway. Changing this forces a new resource to be created.
  required final pulumi.Input<String> gatewayName,

  /// The host name to use for the API Management Gateway Host Name Configuration.
  required final pulumi.Input<String> hostName,

  /// Whether HTTP/2.0 is supported. Defaults to `true`.
  final pulumi.Input<bool?>? http2Enabled,

  /// The name of the API Management Gateway Host Name Configuration. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Whether the API Management Gateway requests a client certificate.
  final pulumi.Input<bool?>? requestClientCertificateEnabled,

  /// Whether TLS 1.0 is supported.
  final pulumi.Input<bool?>? tls10Enabled,

  /// Whether TLS 1.1 is supported.
  final pulumi.Input<bool?>? tls11Enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementId': apiManagementId,
      'certificateId': certificateId,
      'gatewayName': gatewayName,
      'hostName': hostName,
      'http2Enabled': ?http2Enabled,
      'name': ?name,
      'requestClientCertificateEnabled': ?requestClientCertificateEnabled,
      'tls10Enabled': ?tls10Enabled,
      'tls11Enabled': ?tls11Enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementId: pulumi.decodeInput(
        map['apiManagementId'],
        pulumi.decodeString,
      ),
      certificateId: pulumi.decodeInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      gatewayName: pulumi.decodeInput(map['gatewayName'], pulumi.decodeString),
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      http2Enabled: pulumi.decodeOptionalInput(
        map['http2Enabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      requestClientCertificateEnabled: pulumi.decodeOptionalInput(
        map['requestClientCertificateEnabled'],
        pulumi.decodeBool,
      ),
      tls10Enabled: pulumi.decodeOptionalInput(
        map['tls10Enabled'],
        pulumi.decodeBool,
      ),
      tls11Enabled: pulumi.decodeOptionalInput(
        map['tls11Enabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
