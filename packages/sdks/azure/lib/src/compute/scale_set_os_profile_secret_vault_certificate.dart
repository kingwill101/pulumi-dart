// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScaleSetOsProfileSecretVaultCertificate({
  /// (Required, on windows machines) Specifies the certificate store on the Virtual Machine where the certificate should be added to.
  final pulumi.Input<String?>? certificateStore,

  /// It is the Base64 encoding of a JSON Object that which is encoded in UTF-8 of which the contents need to be `data`, `dataType` and `password`.
  required final pulumi.Input<String> certificateUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateStore': ?certificateStore,
      'certificateUrl': certificateUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateStore: pulumi.decodeOptionalInput(
        map['certificateStore'],
        pulumi.decodeString,
      ),
      certificateUrl: pulumi.decodeInput(
        map['certificateUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
