// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceAdminSettings({
  /// Email domain allowlist for the instance.
  /// Define the email domains to which your users can deliver Looker (Google Cloud core) content.
  /// Updating this list will restart the instance. Updating the allowed email domains from terraform
  /// means the value provided will be considered as the entire list and not an amendment to the
  /// existing list of allowed email domains.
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
