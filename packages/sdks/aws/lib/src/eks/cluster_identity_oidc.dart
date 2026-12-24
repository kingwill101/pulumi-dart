// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterIdentityOidc({
  /// Issuer URL for the OpenID Connect identity provider.
  final pulumi.Input<String?>? issuer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'issuer': ?issuer};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
    );
  }
}
