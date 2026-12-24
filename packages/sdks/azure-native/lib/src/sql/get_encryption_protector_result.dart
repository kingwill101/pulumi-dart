// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEncryptionProtector.
class const GetEncryptionProtectorResult({
  /// Key auto rotation opt-in flag. Either true or false.
  final bool? autoRotationEnabled,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource ID.
  final String? id,

  /// Kind of encryption protector. This is metadata used for the Azure portal experience.
  final String? kind,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// The name of the server key.
  final String? serverKeyName,

  /// The encryption protector type like 'ServiceManaged', 'AzureKeyVault'.
  final String? serverKeyType,

  /// Subregion of the encryption protector.
  final String? subregion,

  /// Thumbprint of the server key.
  final String? thumbprint,

  /// Resource type.
  final String? type,

  /// The URI of the server key.
  final String? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRotationEnabled': ?autoRotationEnabled,
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'serverKeyName': ?serverKeyName,
      'serverKeyType': ?serverKeyType,
      'subregion': ?subregion,
      'thumbprint': ?thumbprint,
      'type': ?type,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRotationEnabled: pulumi.decodeOptional(
        map['autoRotationEnabled'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serverKeyName: pulumi.decodeOptional(
        map['serverKeyName'],
        pulumi.decodeString,
      ),
      serverKeyType: pulumi.decodeOptional(
        map['serverKeyType'],
        pulumi.decodeString,
      ),
      subregion: pulumi.decodeOptional(map['subregion'], pulumi.decodeString),
      thumbprint: pulumi.decodeOptional(map['thumbprint'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uri: pulumi.decodeOptional(map['uri'], pulumi.decodeString),
    );
  }
}
