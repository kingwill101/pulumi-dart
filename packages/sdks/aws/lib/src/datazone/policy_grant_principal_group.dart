// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyGrantPrincipalGroup({
  /// Identifier of the group principal.
  required final pulumi.Input<String> groupIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupIdentifier': groupIdentifier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupIdentifier: pulumi.decodeInput(
        map['groupIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
