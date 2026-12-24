// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_certificate_response.dart';

/// Result data returned by getAlias.
class const GetAliasResult({
  /// Resource ID for this alias. Values must match the regular expression `[^/]{1,255}`.
  final String? alias,

  /// Chain of certificates under this alias.
  final GoogleCloudApigeeV1CertificateResponse? certsInfo,

  /// Type of alias.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'certsInfo': ?certsInfo?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptional(map['alias'], pulumi.decodeString),
      certsInfo: pulumi.decodeNullableObject(
        map['certsInfo'],
        GoogleCloudApigeeV1CertificateResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
