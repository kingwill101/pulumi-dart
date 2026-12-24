// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomHostnameSslCustomCertBundle({
  /// If a custom uploaded certificate is used.
  required final pulumi.Input<String> customCertificate,

  /// The key for a custom uploaded certificate.
  required final pulumi.Input<String> customKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customCertificate': customCertificate,
      'customKey': customKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customCertificate: pulumi.decodeInput(
        map['customCertificate'],
        pulumi.decodeString,
      ),
      customKey: pulumi.decodeInput(map['customKey'], pulumi.decodeString),
    );
  }
}
