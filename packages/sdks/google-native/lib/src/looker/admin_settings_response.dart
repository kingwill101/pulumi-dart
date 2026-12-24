import 'package:pulumi/pulumi.dart' as pulumi;

/// Looker instance Admin settings fields.
class const AdminSettingsResponse({
  /// Email domain allowlist for the instance.
  required final pulumi.Input<List<String>> allowedEmailDomains,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedEmailDomains': allowedEmailDomains};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedEmailDomains: pulumi.decodeInput(
        map['allowedEmailDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
