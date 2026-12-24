// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getGatewayHostNameConfiguration.
class const GetGatewayHostNameConfigurationResult({
  final String? apiManagementId,

  /// The ID of the certificate used for TLS connection establishment.
  final String? certificateId,
  final String? gatewayName,

  /// The host name used for the API Management Gateway Host Name Configuration.
  final String? hostName,

  /// Whether HTTP/2.0 is supported.
  final bool? http2Enabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// Whether the API Management Gateway requests a client certificate.
  final bool? requestClientCertificateEnabled,

  /// Whether TLS 1.0 is supported.
  final bool? tls10Enabled,

  /// Whether TLS 1.1 is supported.
  final bool? tls11Enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementId': ?apiManagementId,
      'certificateId': ?certificateId,
      'gatewayName': ?gatewayName,
      'hostName': ?hostName,
      'http2Enabled': ?http2Enabled,
      'id': ?id,
      'name': ?name,
      'requestClientCertificateEnabled': ?requestClientCertificateEnabled,
      'tls10Enabled': ?tls10Enabled,
      'tls11Enabled': ?tls11Enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementId: pulumi.decodeOptional(
        map['apiManagementId'],
        pulumi.decodeString,
      ),
      certificateId: pulumi.decodeOptional(
        map['certificateId'],
        pulumi.decodeString,
      ),
      gatewayName: pulumi.decodeOptional(
        map['gatewayName'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeOptional(map['hostName'], pulumi.decodeString),
      http2Enabled: pulumi.decodeOptional(
        map['http2Enabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      requestClientCertificateEnabled: pulumi.decodeOptional(
        map['requestClientCertificateEnabled'],
        pulumi.decodeBool,
      ),
      tls10Enabled: pulumi.decodeOptional(
        map['tls10Enabled'],
        pulumi.decodeBool,
      ),
      tls11Enabled: pulumi.decodeOptional(
        map['tls11Enabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
