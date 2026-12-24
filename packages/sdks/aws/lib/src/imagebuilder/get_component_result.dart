// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getComponent.
class const GetComponentResult({
  final String? arn,

  /// Change description of the component.
  final String? changeDescription,

  /// Data of the component.
  final String? data,

  /// Date the component was created.
  final String? dateCreated,

  /// Description of the component.
  final String? description,

  /// Encryption status of the component.
  final bool? encrypted,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ARN of the KMS Key used to encrypt the component.
  final String? kmsKeyId,

  /// Name of the component.
  final String? name,

  /// Owner of the component.
  final String? owner,

  /// Platform of the component.
  final String? platform,
  final String? region,

  /// Operating Systems (OSes) supported by the component.
  final List<String>? supportedOsVersions,

  /// Key-value map of resource tags for the component.
  final Map<String, String>? tags,

  /// Type of the component.
  final String? type,

  /// Version of the component.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'changeDescription': ?changeDescription,
      'data': ?data,
      'dateCreated': ?dateCreated,
      'description': ?description,
      'encrypted': ?encrypted,
      'id': ?id,
      'kmsKeyId': ?kmsKeyId,
      'name': ?name,
      'owner': ?owner,
      'platform': ?platform,
      'region': ?region,
      'supportedOsVersions': ?supportedOsVersions,
      'tags': ?tags,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      changeDescription: pulumi.decodeOptional(
        map['changeDescription'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeOptional(map['data'], pulumi.decodeString),
      dateCreated: pulumi.decodeOptional(
        map['dateCreated'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      encrypted: pulumi.decodeOptional(map['encrypted'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      owner: pulumi.decodeOptional(map['owner'], pulumi.decodeString),
      platform: pulumi.decodeOptional(map['platform'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      supportedOsVersions: pulumi.decodeOptional(
        map['supportedOsVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
