// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_config_public_key.dart';
import 'certificate_config_subject_config.dart';
import 'certificate_config_subject_key_id.dart';
import 'certificate_config_x509_config.dart';

class const CertificateConfig({
  /// A PublicKey describes a public key.
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedConfigX509Config"&gt;&lt;/a&gt;The `x509Config` block supports:
  required final pulumi.Input<CertificateConfigPublicKey> publicKey,

  /// Specifies some of the values in a certificate that are related to the subject.
  /// Structure is documented below.
  required final pulumi.Input<CertificateConfigSubjectConfig> subjectConfig,

  /// When specified this provides a custom SKI to be used in the certificate. This should only be used to maintain a SKI of an existing CA originally created outside CA service, which was not generated using method (1) described in RFC 5280 section 4.2.1.2..
  /// Structure is documented below.
  final pulumi.Input<CertificateConfigSubjectKeyId?>? subjectKeyId,

  /// Describes how some of the technical X.509 fields in a certificate should be populated.
  /// Structure is documented below.
  required final pulumi.Input<CertificateConfigX509Config> x509Config,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicKey':
          pulumi.Input.mapInputValue<
            CertificateConfigPublicKey,
            Map<String, dynamic>
          >(publicKey, (value) => value.toMap()),
      'subjectConfig':
          pulumi.Input.mapInputValue<
            CertificateConfigSubjectConfig,
            Map<String, dynamic>
          >(subjectConfig, (value) => value.toMap()),
      'subjectKeyId':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateConfigSubjectKeyId,
            Map<String, dynamic>
          >(subjectKeyId, (value) => value.toMap()),
      'x509Config':
          pulumi.Input.mapInputValue<
            CertificateConfigX509Config,
            Map<String, dynamic>
          >(x509Config, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicKey: pulumi.decodeObjectInput(
        map['publicKey'],
        CertificateConfigPublicKey.fromMap,
      ),
      subjectConfig: pulumi.decodeObjectInput(
        map['subjectConfig'],
        CertificateConfigSubjectConfig.fromMap,
      ),
      subjectKeyId: pulumi.decodeOptionalObjectInput(
        map['subjectKeyId'],
        CertificateConfigSubjectKeyId.fromMap,
      ),
      x509Config: pulumi.decodeObjectInput(
        map['x509Config'],
        CertificateConfigX509Config.fromMap,
      ),
    );
  }
}
