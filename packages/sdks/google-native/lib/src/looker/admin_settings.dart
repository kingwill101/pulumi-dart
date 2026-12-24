// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Looker instance Admin settings fields.
class const AdminSettings({
  /// Email domain allowlist for the instance.
  final pulumi.Input<List<String>?>? allowedEmailDomains,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedEmailDomains': ?allowedEmailDomains};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedEmailDomains: pulumi.decodeOptionalInput(
        map['allowedEmailDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
