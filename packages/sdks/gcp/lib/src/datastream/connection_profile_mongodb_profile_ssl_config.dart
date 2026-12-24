// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionProfileMongodbProfileSslConfig({
  /// PEM-encoded certificate of the CA that signed the source database
  /// server's certificate.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? caCertificate,

  /// (Output)
  /// Indicates whether the clientKey field is set.
  final pulumi.Input<bool?>? caCertificateSet,

  /// PEM-encoded certificate that will be used by the replica to
  /// authenticate against the source database server. If this field
  /// is used then the 'clientKey' and the 'caCertificate' fields are
  /// mandatory.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? clientCertificate,

  /// (Output)
  /// Indicates whether the clientCertificate field is set.
  final pulumi.Input<bool?>? clientCertificateSet,

  /// PEM-encoded private key associated with the Client Certificate.
  /// If this field is used then the 'client_certificate' and the
  /// 'ca_certificate' fields are mandatory.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? clientKey,

  /// (Output)
  /// Indicates whether the clientKey field is set.
  final pulumi.Input<bool?>? clientKeySet,

  /// A reference to a Secret Manager resource name storing the
  /// PEM-encoded private key. Mutually exclusive with clientKey.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? secretManagerStoredClientKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCertificate': ?caCertificate,
      'caCertificateSet': ?caCertificateSet,
      'clientCertificate': ?clientCertificate,
      'clientCertificateSet': ?clientCertificateSet,
      'clientKey': ?clientKey,
      'clientKeySet': ?clientKeySet,
      'secretManagerStoredClientKey': ?secretManagerStoredClientKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCertificate: pulumi.decodeOptionalInput(
        map['caCertificate'],
        pulumi.decodeString,
      ),
      caCertificateSet: pulumi.decodeOptionalInput(
        map['caCertificateSet'],
        pulumi.decodeBool,
      ),
      clientCertificate: pulumi.decodeOptionalInput(
        map['clientCertificate'],
        pulumi.decodeString,
      ),
      clientCertificateSet: pulumi.decodeOptionalInput(
        map['clientCertificateSet'],
        pulumi.decodeBool,
      ),
      clientKey: pulumi.decodeOptionalInput(
        map['clientKey'],
        pulumi.decodeString,
      ),
      clientKeySet: pulumi.decodeOptionalInput(
        map['clientKeySet'],
        pulumi.decodeBool,
      ),
      secretManagerStoredClientKey: pulumi.decodeOptionalInput(
        map['secretManagerStoredClientKey'],
        pulumi.decodeString,
      ),
    );
  }
}
