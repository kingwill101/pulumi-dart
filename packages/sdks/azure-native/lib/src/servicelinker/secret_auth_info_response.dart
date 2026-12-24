// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication info when authType is secret
class const SecretAuthInfoResponse({
  /// Optional. Indicates how to configure authentication. If optInAllAuth, service linker configures authentication such as enabling identity on source resource and granting RBAC roles. If optOutAllAuth, opt out authentication setup. Default is optInAllAuth.
  final pulumi.Input<String?>? authMode,

  /// The authentication type.
  /// Expected value is 'secret'.
  required final pulumi.Input<String> authType,

  /// Username or account name for secret auth.
  final pulumi.Input<String?>? name,

  /// Password or key vault secret for secret auth.
  final pulumi.Input<dynamic>? secretInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMode': ?authMode,
      'authType': authType,
      'name': ?name,
      'secretInfo': ?secretInfo,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMode: pulumi.decodeOptionalInput(
        map['authMode'],
        pulumi.decodeString,
      ),
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secretInfo: pulumi.decodeOptionalInput(
        map['secretInfo'],
        (value) => value,
      ),
    );
  }
}
