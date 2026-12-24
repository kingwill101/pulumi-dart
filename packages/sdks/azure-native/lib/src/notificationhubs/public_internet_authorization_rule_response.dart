// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A default (public Internet) network authorization rule, which contains rights if no other network rule matches.
class const PublicInternetAuthorizationRuleResponse({
  /// List of access rights.
  required final pulumi.Input<List<String>> rights,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'rights': rights};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rights: pulumi.decodeInput(
        map['rights'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
