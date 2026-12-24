import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of OIDC
class const OIDCResponse({
  /// &lt;p&gt;The issuer URL for the OIDC identity provider.&lt;/p&gt;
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
