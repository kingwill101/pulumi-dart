// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpnServerConfigurationRadiusServerRootCertificate({
  /// A name used to uniquely identify this certificate.
  required final pulumi.Input<String> name,

  /// The Public Key Data associated with the Certificate.
  required final pulumi.Input<String> publicCertData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'publicCertData': publicCertData};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      publicCertData: pulumi.decodeInput(
        map['publicCertData'],
        pulumi.decodeString,
      ),
    );
  }
}
