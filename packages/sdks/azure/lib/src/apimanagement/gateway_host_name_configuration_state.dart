// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering GatewayHostNameConfiguration resources.
class const GatewayHostNameConfigurationState({
  /// The ID of the API Management Service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? apiManagementId,

  /// The certificate ID to be used for TLS connection establishment.
  final pulumi.Input<String?>? certificateId,

  /// The name of the API Management Gateway. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? gatewayName,

  /// The host name to use for the API Management Gateway Host Name Configuration.
  final pulumi.Input<String?>? hostName,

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
      'apiManagementId': ?apiManagementId,
      'certificateId': ?certificateId,
      'gatewayName': ?gatewayName,
      'hostName': ?hostName,
      'http2Enabled': ?http2Enabled,
      'name': ?name,
      'requestClientCertificateEnabled': ?requestClientCertificateEnabled,
      'tls10Enabled': ?tls10Enabled,
      'tls11Enabled': ?tls11Enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementId: pulumi.decodeOptionalInput(
        map['apiManagementId'],
        pulumi.decodeString,
      ),
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      gatewayName: pulumi.decodeOptionalInput(
        map['gatewayName'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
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
