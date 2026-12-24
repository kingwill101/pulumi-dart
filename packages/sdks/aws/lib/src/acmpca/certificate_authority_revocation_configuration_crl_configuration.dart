// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateAuthorityRevocationConfigurationCrlConfiguration({
  /// Name inserted into the certificate CRL Distribution Points extension that enables the use of an alias for the CRL distribution point. Use this value if you don't want the name of your S3 bucket to be public. Must be less than or equal to 253 characters in length.
  final pulumi.Input<String?>? customCname,

  /// Configures a custom path for the CRL in S3. If specified, the CRL will be written to `s3://&lt;s3_bucket_name&gt;/&lt;custom_path&gt;/&lt;crl_file&gt;`. Must conform to the pattern `[-a-zA-Z0-9;?:@&=+$,%_.!~*()']+(/[-a-zA-Z0-9;?:@&=+$,%_.!~*()']+)*` and be between 0 and 253 characters in length.
  final pulumi.Input<String?>? customPath,

  /// Boolean value that specifies whether certificate revocation lists (CRLs) are enabled. Defaults to `false`.
  final pulumi.Input<bool?>? enabled,

  /// Number of days until a certificate expires. Must be between 1 and 5000.
  final pulumi.Input<int?>? expirationInDays,

  /// Name of the S3 bucket that contains the CRL. If you do not provide a value for the `customCname` argument, the name of your S3 bucket is placed into the CRL Distribution Points extension of the issued certificate. You must specify a bucket policy that allows ACM PCA to write the CRL to your bucket. Must be between 3 and 255 characters in length.
  final pulumi.Input<String?>? s3BucketName,

  /// Determines whether the CRL will be publicly readable or privately held in the CRL Amazon S3 bucket. Defaults to `PUBLIC_READ`.
  final pulumi.Input<String?>? s3ObjectAcl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customCname': ?customCname,
      'customPath': ?customPath,
      'enabled': ?enabled,
      'expirationInDays': ?expirationInDays,
      's3BucketName': ?s3BucketName,
      's3ObjectAcl': ?s3ObjectAcl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customCname: pulumi.decodeOptionalInput(
        map['customCname'],
        pulumi.decodeString,
      ),
      customPath: pulumi.decodeOptionalInput(
        map['customPath'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expirationInDays: pulumi.decodeOptionalInput(
        map['expirationInDays'],
        pulumi.decodeInt,
      ),
      s3BucketName: pulumi.decodeOptionalInput(
        map['s3BucketName'],
        pulumi.decodeString,
      ),
      s3ObjectAcl: pulumi.decodeOptionalInput(
        map['s3ObjectAcl'],
        pulumi.decodeString,
      ),
    );
  }
}
