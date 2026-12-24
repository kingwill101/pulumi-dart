import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of Single Sign-On mechanism being used
enum SingleSignOnType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  saml("Saml"),
  openId("OpenId");

  static SingleSignOnType fromValue(String value) => switch (value) {
    "Saml" => .saml,
    "OpenId" => .openId,
    _ => throw ArgumentError('Unknown SingleSignOnType value: $value'),
  };
}
