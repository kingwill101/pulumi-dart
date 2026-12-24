// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listEndpointIngressGatewayCredentials.
class const ListEndpointIngressGatewayCredentialsResult({
  /// Access key for hybrid connection.
  final String? accessKey,

  /// The expiration of access key in unix time.
  final double? expiresOn,

  /// The ingress hostname.
  final String? hostname,

  /// Azure Relay hybrid connection name for the resource.
  final String? hybridConnectionName,

  /// The namespace name.
  final String? namespaceName,

  /// The suffix domain name of relay namespace.
  final String? namespaceNameSuffix,

  /// The arc ingress gateway server app id.
  final String? serverId,

  /// The token to access the enabled service.
  final String? serviceConfigurationToken,

  /// The target resource home tenant id.
  final String? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKey': ?accessKey,
      'expiresOn': ?expiresOn,
      'hostname': ?hostname,
      'hybridConnectionName': ?hybridConnectionName,
      'namespaceName': ?namespaceName,
      'namespaceNameSuffix': ?namespaceNameSuffix,
      'serverId': ?serverId,
      'serviceConfigurationToken': ?serviceConfigurationToken,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKey: pulumi.decodeOptional(map['accessKey'], pulumi.decodeString),
      expiresOn: pulumi.decodeOptional(map['expiresOn'], pulumi.decodeNumber),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      hybridConnectionName: pulumi.decodeOptional(
        map['hybridConnectionName'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeOptional(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      namespaceNameSuffix: pulumi.decodeOptional(
        map['namespaceNameSuffix'],
        pulumi.decodeString,
      ),
      serverId: pulumi.decodeOptional(map['serverId'], pulumi.decodeString),
      serviceConfigurationToken: pulumi.decodeOptional(
        map['serviceConfigurationToken'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
    );
  }
}
