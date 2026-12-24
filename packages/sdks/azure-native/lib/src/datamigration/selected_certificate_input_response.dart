// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Info for certificate to be exported for TDE enabled databases.
class const SelectedCertificateInputResponse({
  /// Name of certificate to be exported.
  required final pulumi.Input<String> certificateName,

  /// Password to use for encrypting the exported certificate.
  required final pulumi.Input<String> password,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateName': certificateName,
      'password': password,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateName: pulumi.decodeInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
    );
  }
}
