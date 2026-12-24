// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCertificateAuthorityRevocationConfigurationCrlConfiguration({
  /// Name inserted into the certificate CRL Distribution Points extension that enables the use of an alias for the CRL distribution point.
  required final pulumi.Input<String> customCname,

  /// Custom path for the CRL in S3.
  required final pulumi.Input<String> customPath,

  /// Boolean value that specifies whether a custom OCSP responder is enabled.
  required final pulumi.Input<bool> enabled,

  /// Number of days until a certificate expires.
  required final pulumi.Input<int> expirationInDays,

  /// Name of the S3 bucket that contains the CRL.
  required final pulumi.Input<String> s3BucketName,

  /// Whether the CRL is publicly readable or privately held in the CRL Amazon S3 bucket.
  required final pulumi.Input<String> s3ObjectAcl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customCname': customCname,
      'customPath': customPath,
      'enabled': enabled,
      'expirationInDays': expirationInDays,
      's3BucketName': s3BucketName,
      's3ObjectAcl': s3ObjectAcl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customCname: pulumi.decodeInput(map['customCname'], pulumi.decodeString),
      customPath: pulumi.decodeInput(map['customPath'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      expirationInDays: pulumi.decodeInput(
        map['expirationInDays'],
        pulumi.decodeInt,
      ),
      s3BucketName: pulumi.decodeInput(
        map['s3BucketName'],
        pulumi.decodeString,
      ),
      s3ObjectAcl: pulumi.decodeInput(map['s3ObjectAcl'], pulumi.decodeString),
    );
  }
}
