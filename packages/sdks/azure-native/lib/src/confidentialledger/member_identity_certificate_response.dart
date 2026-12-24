// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_tags_response.dart';

/// Object representing MemberIdentityCertificate for Managed CCF.
class const MemberIdentityCertificateResponse({
  /// Member Identity Certificate
  final pulumi.Input<String?>? certificate,

  /// Member Identity Certificate Encryption Key
  final pulumi.Input<String?>? encryptionkey,
  final pulumi.Input<List<CertificateTagsResponse>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'encryptionkey': ?encryptionkey,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateTagsResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateTagsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      encryptionkey: pulumi.decodeOptionalInput(
        map['encryptionkey'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) =>
            pulumi.decodeObjectList(value, CertificateTagsResponse.fromMap),
      ),
    );
  }
}
