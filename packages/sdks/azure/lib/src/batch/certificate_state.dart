// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Certificate resources.
class const CertificateState({
  /// Specifies the name of the Batch account. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? accountName,

  /// The base64-encoded contents of the certificate.
  final pulumi.Input<String?>? certificate,

  /// The format of the certificate. Possible values are `Cer` or `Pfx`.
  final pulumi.Input<String?>? format,

  /// The generated name of the certificate.
  final pulumi.Input<String?>? name,

  /// The password to access the certificate's private key. This can only be specified when `format` is `Pfx`.
  final pulumi.Input<String?>? password,

  /// The public key of the certificate.
  final pulumi.Input<String?>? publicData,

  /// The name of the resource group in which to create the Batch account. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The thumbprint of the certificate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? thumbprint,

  /// The algorithm of the certificate thumbprint. At this time the only supported value is `SHA1`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? thumbprintAlgorithm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'certificate': ?certificate,
      'format': ?format,
      'name': ?name,
      'password': ?password,
      'publicData': ?publicData,
      'resourceGroupName': ?resourceGroupName,
      'thumbprint': ?thumbprint,
      'thumbprintAlgorithm': ?thumbprintAlgorithm,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      publicData: pulumi.decodeOptionalInput(
        map['publicData'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
      thumbprintAlgorithm: pulumi.decodeOptionalInput(
        map['thumbprintAlgorithm'],
        pulumi.decodeString,
      ),
    );
  }
}
