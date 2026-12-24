// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Manual TLS server certificate management through a defined secret
class const ManualCertMethodResponse({
  /// secret containing TLS cert.
  required final pulumi.Input<String> secretName,

  /// namespace of secret; omit to use default namespace.
  final pulumi.Input<String?>? secretNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretName': secretName,
      'secretNamespace': ?secretNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretName: pulumi.decodeInput(map['secretName'], pulumi.decodeString),
      secretNamespace: pulumi.decodeOptionalInput(
        map['secretNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
