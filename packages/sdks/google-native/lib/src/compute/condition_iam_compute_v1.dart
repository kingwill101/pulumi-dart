import 'package:pulumi/pulumi.dart' as pulumi;

/// This is deprecated and has no effect. Do not use.
enum ConditionIamComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  approver("APPROVER"),
  attribution("ATTRIBUTION"),
  authority("AUTHORITY"),
  credentialsType("CREDENTIALS_TYPE"),
  credsAssertion("CREDS_ASSERTION"),
  justificationType("JUSTIFICATION_TYPE"),
  noAttr("NO_ATTR"),
  securityRealm("SECURITY_REALM");

  static ConditionIamComputeV1 fromValue(String value) => switch (value) {
    "APPROVER" => .approver,
    "ATTRIBUTION" => .attribution,
    "AUTHORITY" => .authority,
    "CREDENTIALS_TYPE" => .credentialsType,
    "CREDS_ASSERTION" => .credsAssertion,
    "JUSTIFICATION_TYPE" => .justificationType,
    "NO_ATTR" => .noAttr,
    "SECURITY_REALM" => .securityRealm,
    _ => throw ArgumentError('Unknown ConditionIamComputeV1 value: $value'),
  };
}
