// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRegionSslCertificate.
class const GetRegionSslCertificateResult({
  final String? certificate,
  final int? certificateId,
  final String? creationTimestamp,
  final String? deletionPolicy,
  final String? description,
  final String? expireTime,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? namePrefix,
  final String? privateKey,
  final String? privateKeyWo,
  final String? privateKeyWoVersion,
  final String? project,
  final String? region,
  final String? selfLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'certificateId': ?certificateId,
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'expireTime': ?expireTime,
      'id': ?id,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'privateKey': ?privateKey,
      'privateKeyWo': ?privateKeyWo,
      'privateKeyWoVersion': ?privateKeyWoVersion,
      'project': ?project,
      'region': ?region,
      'selfLink': ?selfLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptional(
        map['certificate'],
        pulumi.decodeString,
      ),
      certificateId: pulumi.decodeOptional(
        map['certificateId'],
        pulumi.decodeInt,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptional(map['namePrefix'], pulumi.decodeString),
      privateKey: pulumi.decodeOptional(map['privateKey'], pulumi.decodeString),
      privateKeyWo: pulumi.decodeOptional(
        map['privateKeyWo'],
        pulumi.decodeString,
      ),
      privateKeyWoVersion: pulumi.decodeOptional(
        map['privateKeyWoVersion'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
    );
  }
}
