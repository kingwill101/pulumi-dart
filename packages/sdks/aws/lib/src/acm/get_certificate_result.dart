// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCertificate.
class const GetCertificateResult({
  /// ARN of the found certificate, suitable for referencing in other resources that support ACM certificates.
  final String? arn,

  /// ACM-issued certificate.
  final String? certificate,

  /// Certificates forming the requested ACM-issued certificate's chain of trust. The chain consists of the certificate of the issuing CA and the intermediate certificates of any other subordinate CAs.
  final String? certificateChain,
  final String? domain,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<String>? keyTypes,
  final bool? mostRecent,
  final String? region,

  /// Status of the found certificate.
  final String? status,
  final List<String>? statuses,

  /// Mapping of tags for the resource.
  final Map<String, String>? tags,
  final List<String>? types,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'certificate': ?certificate,
      'certificateChain': ?certificateChain,
      'domain': ?domain,
      'id': ?id,
      'keyTypes': ?keyTypes,
      'mostRecent': ?mostRecent,
      'region': ?region,
      'status': ?status,
      'statuses': ?statuses,
      'tags': ?tags,
      'types': ?types,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      certificate: pulumi.decodeOptional(
        map['certificate'],
        pulumi.decodeString,
      ),
      certificateChain: pulumi.decodeOptional(
        map['certificateChain'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyTypes: pulumi.decodeOptional(
        map['keyTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statuses: pulumi.decodeOptional(
        map['statuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      types: pulumi.decodeOptional(
        map['types'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
