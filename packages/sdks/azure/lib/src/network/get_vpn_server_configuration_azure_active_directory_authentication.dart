// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVpnServerConfigurationAzureActiveDirectoryAuthentication({
  /// The Audience which should be used for authentication.
  required final pulumi.Input<String> audience,

  /// The Issuer which should be used for authentication.
  required final pulumi.Input<String> issuer,

  /// The Tenant which should be used for authentication.
  required final pulumi.Input<String> tenant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audience': audience,
      'issuer': issuer,
      'tenant': tenant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audience: pulumi.decodeInput(map['audience'], pulumi.decodeString),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      tenant: pulumi.decodeInput(map['tenant'], pulumi.decodeString),
    );
  }
}
