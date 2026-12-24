// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listEndpointCredentials.
class const ListEndpointCredentialsResult({
  /// Access key for hybrid connection.
  final String? accessKey,

  /// The expiration of access key in unix time.
  final double? expiresOn,

  /// Azure Relay hybrid connection name for the resource.
  final String? hybridConnectionName,

  /// The namespace name.
  final String? namespaceName,

  /// The suffix domain name of relay namespace.
  final String? namespaceNameSuffix,

  /// The token to access the enabled service.
  final String? serviceConfigurationToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKey': ?accessKey,
      'expiresOn': ?expiresOn,
      'hybridConnectionName': ?hybridConnectionName,
      'namespaceName': ?namespaceName,
      'namespaceNameSuffix': ?namespaceNameSuffix,
      'serviceConfigurationToken': ?serviceConfigurationToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKey: pulumi.decodeOptional(map['accessKey'], pulumi.decodeString),
      expiresOn: pulumi.decodeOptional(map['expiresOn'], pulumi.decodeNumber),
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
      serviceConfigurationToken: pulumi.decodeOptional(
        map['serviceConfigurationToken'],
        pulumi.decodeString,
      ),
    );
  }
}
