// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateSelfManaged({
  /// (Optional, Deprecated)
  /// The certificate chain in PEM-encoded form.
  /// Leaf certificate comes first, followed by intermediate ones if any.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  ///
  /// &gt; **Warning:** `certificatePem` is deprecated and will be removed in a future major release. Use `pemCertificate` instead.
  final pulumi.Input<String?>? certificatePem,

  /// The certificate chain in PEM-encoded form.
  /// Leaf certificate comes first, followed by intermediate ones if any.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? pemCertificate,

  /// The private key of the leaf certificate in PEM-encoded form.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? pemPrivateKey,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// (Optional, Write-Only)
  /// The private key of the leaf certificate in PEM-encoded form.
  /// **Note**: This property is write-only and will not be read from the API.
  ///
  /// &gt; **Note:** One of `pemPrivateKey` or `pemPrivateKeyWo` can only be set.
  final pulumi.Input<String?>? pemPrivateKeyWo,

  /// Triggers update of `pemPrivateKeyWo` write-only. Increment this value when an update to `pemPrivateKeyWo` is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  final pulumi.Input<String?>? pemPrivateKeyWoVersion,

  /// (Optional, Deprecated)
  /// The private key of the leaf certificate in PEM-encoded form.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  ///
  /// &gt; **Warning:** `privateKeyPem` is deprecated and will be removed in a future major release. Use `pemPrivateKey` instead.
  final pulumi.Input<String?>? privateKeyPem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificatePem': ?certificatePem,
      'pemCertificate': ?pemCertificate,
      'pemPrivateKey': ?pemPrivateKey,
      'pemPrivateKeyWo': ?pemPrivateKeyWo,
      'pemPrivateKeyWoVersion': ?pemPrivateKeyWoVersion,
      'privateKeyPem': ?privateKeyPem,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificatePem: pulumi.decodeOptionalInput(
        map['certificatePem'],
        pulumi.decodeString,
      ),
      pemCertificate: pulumi.decodeOptionalInput(
        map['pemCertificate'],
        pulumi.decodeString,
      ),
      pemPrivateKey: pulumi.decodeOptionalInput(
        map['pemPrivateKey'],
        pulumi.decodeString,
      ),
      pemPrivateKeyWo: pulumi.decodeOptionalInput(
        map['pemPrivateKeyWo'],
        pulumi.decodeString,
      ),
      pemPrivateKeyWoVersion: pulumi.decodeOptionalInput(
        map['pemPrivateKeyWoVersion'],
        pulumi.decodeString,
      ),
      privateKeyPem: pulumi.decodeOptionalInput(
        map['privateKeyPem'],
        pulumi.decodeString,
      ),
    );
  }
}
