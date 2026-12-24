// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trust_store_ca_certificates_bundle_source_ca_certificates_bundle_s3_location.dart';

class const TrustStoreCaCertificatesBundleSource({
  /// Configuration block for the S3 location of the CA certificates bundle. See `caCertificatesBundleS3Location` below.
  required final pulumi.Input<
    TrustStoreCaCertificatesBundleSourceCaCertificatesBundleS3Location
  >
  caCertificatesBundleS3Location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCertificatesBundleS3Location':
          pulumi.Input.mapInputValue<
            TrustStoreCaCertificatesBundleSourceCaCertificatesBundleS3Location,
            Map<String, dynamic>
          >(caCertificatesBundleS3Location, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCertificatesBundleS3Location: pulumi.decodeObjectInput(
        map['caCertificatesBundleS3Location'],
        TrustStoreCaCertificatesBundleSourceCaCertificatesBundleS3Location
            .fromMap,
      ),
    );
  }
}
