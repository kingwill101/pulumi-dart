// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainNameMutualTlsAuthentication({
  /// Amazon S3 URL that specifies the truststore for mutual TLS authentication, for example, `s3://bucket-name/key-name`. The truststore can contain certificates from public or private certificate authorities. To update the truststore, upload a new version to S3, and then update your custom domain name to use the new version.
  required final pulumi.Input<String> truststoreUri,

  /// Version of the S3 object that contains the truststore. To specify a version, you must have versioning enabled for the S3 bucket.
  final pulumi.Input<String?>? truststoreVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'truststoreUri': truststoreUri,
      'truststoreVersion': ?truststoreVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      truststoreUri: pulumi.decodeInput(
        map['truststoreUri'],
        pulumi.decodeString,
      ),
      truststoreVersion: pulumi.decodeOptionalInput(
        map['truststoreVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
