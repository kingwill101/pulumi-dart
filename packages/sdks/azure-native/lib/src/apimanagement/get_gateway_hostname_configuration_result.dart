// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getGatewayHostnameConfiguration.
class const GetGatewayHostnameConfigurationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Identifier of Certificate entity that will be used for TLS connection establishment
  final String? certificateId,

  /// Hostname value. Supports valid domain name, partial or full wildcard
  final String? hostname,

  /// Specifies if HTTP/2.0 is supported
  final bool? http2Enabled,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Determines whether gateway requests client certificate
  final bool? negotiateClientCertificate,

  /// Specifies if TLS 1.0 is supported
  final bool? tls10Enabled,

  /// Specifies if TLS 1.1 is supported
  final bool? tls11Enabled,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'certificateId': ?certificateId,
      'hostname': ?hostname,
      'http2Enabled': ?http2Enabled,
      'id': ?id,
      'name': ?name,
      'negotiateClientCertificate': ?negotiateClientCertificate,
      'tls10Enabled': ?tls10Enabled,
      'tls11Enabled': ?tls11Enabled,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      certificateId: pulumi.decodeOptional(
        map['certificateId'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      http2Enabled: pulumi.decodeOptional(
        map['http2Enabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      negotiateClientCertificate: pulumi.decodeOptional(
        map['negotiateClientCertificate'],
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
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
