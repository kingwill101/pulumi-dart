// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getManagedInstanceKey.
class const GetManagedInstanceKeyResult({
  /// Key auto rotation opt-in flag. Either true or false.
  final bool? autoRotationEnabled,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The key creation date.
  final String? creationDate,

  /// Resource ID.
  final String? id,

  /// Kind of encryption protector. This is metadata used for the Azure portal experience.
  final String? kind,

  /// Resource name.
  final String? name,

  /// Thumbprint of the key.
  final String? thumbprint,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRotationEnabled': ?autoRotationEnabled,
      'azureApiVersion': ?azureApiVersion,
      'creationDate': ?creationDate,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'thumbprint': ?thumbprint,
      'type': ?type,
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
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      thumbprint: pulumi.decodeOptional(map['thumbprint'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
