import 'package:pulumi/pulumi.dart' as pulumi;

/// Trusted attributes supplied by the IAM system.
enum ConditionIamGameservicesV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  noAttr("NO_ATTR"),
  authority("AUTHORITY"),
  attribution("ATTRIBUTION"),
  securityRealm("SECURITY_REALM"),
  approver("APPROVER"),
  justificationType("JUSTIFICATION_TYPE"),
  credentialsType("CREDENTIALS_TYPE"),
  credsAssertion("CREDS_ASSERTION");

  static ConditionIamGameservicesV1beta fromValue(String value) =>
      switch (value) {
        "NO_ATTR" => .noAttr,
        "AUTHORITY" => .authority,
        "ATTRIBUTION" => .attribution,
        "SECURITY_REALM" => .securityRealm,
        "APPROVER" => .approver,
        "JUSTIFICATION_TYPE" => .justificationType,
        "CREDENTIALS_TYPE" => .credentialsType,
        "CREDS_ASSERTION" => .credsAssertion,
        _ => throw ArgumentError(
          'Unknown ConditionIamGameservicesV1beta value: $value',
        ),
      };
}
