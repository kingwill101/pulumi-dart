// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSecretVersionAccess.
class const GetSecretVersionAccessResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? isSecretDataBase64,

  /// The resource name of the SecretVersion. Format:
  /// `projects/{{project}}/secrets/{{secret_id}}/versions/{{version}}`
  final String? name,
  final String? project,
  final String? secret,

  /// The secret data. No larger than 64KiB.
  final String? secretData,
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'isSecretDataBase64': ?isSecretDataBase64,
      'name': ?name,
      'project': ?project,
      'secret': ?secret,
      'secretData': ?secretData,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isSecretDataBase64: pulumi.decodeOptional(
        map['isSecretDataBase64'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      secret: pulumi.decodeOptional(map['secret'], pulumi.decodeString),
      secretData: pulumi.decodeOptional(map['secretData'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
