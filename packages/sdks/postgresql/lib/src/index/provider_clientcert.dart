// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderClientcert({
  /// The SSL client certificate file path. The file must contain PEM encoded data.
  required final pulumi.Input<String> cert,

  /// The SSL client certificate private key file path. The file must contain PEM encoded data.
  required final pulumi.Input<String> key,

  /// Must be set to true if you are inlining the cert/key instead of using a file path.
  final pulumi.Input<bool?>? sslinline,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cert': cert, 'key': key, 'sslinline': ?sslinline};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cert: pulumi.decodeInput(map['cert'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      sslinline: pulumi.decodeOptionalInput(
        map['sslinline'],
        pulumi.decodeBool,
      ),
    );
  }
}
