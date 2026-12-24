// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRegionalParameterVersion.
class const GetRegionalParameterVersionResult({
  /// The time at which the Regional Parameter Version was created.
  final String? createTime,

  /// The current state of the Regional Parameter Version.
  final bool? disabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The resource name of the Cloud KMS CryptoKeyVersion used to decrypt regional parameter version payload. Format `projects/{{project}}/locations/{{location}}/keyRings/{{key_ring}}/cryptoKeys/{{crypto_key}}/cryptoKeyVersions/{{crypto_key_version}}`
  final String? kmsKeyVersion,
  final String? location,

  /// The resource name of the Regional Parameter Version. Format:
  /// `projects/{{project}}/locations/{{location}}/parameters/{{parameter_id}}/versions/{{parameter_version_id}}`
  final String? name,
  final String? parameter,

  /// The regional parameter data.
  final String? parameterData,
  final String? parameterVersionId,
  final String? project,

  /// The time at which the Regional Parameter Version was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'disabled': ?disabled,
      'id': ?id,
      'kmsKeyVersion': ?kmsKeyVersion,
      'location': ?location,
      'name': ?name,
      'parameter': ?parameter,
      'parameterData': ?parameterData,
      'parameterVersionId': ?parameterVersionId,
      'project': ?project,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      disabled: pulumi.decodeOptional(map['disabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyVersion: pulumi.decodeOptional(
        map['kmsKeyVersion'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameter: pulumi.decodeOptional(map['parameter'], pulumi.decodeString),
      parameterData: pulumi.decodeOptional(
        map['parameterData'],
        pulumi.decodeString,
      ),
      parameterVersionId: pulumi.decodeOptional(
        map['parameterVersionId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
