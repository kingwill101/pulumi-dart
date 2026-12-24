// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Credential reference type.
class const CredentialReferenceResponse({
  /// Reference credential name.
  required final pulumi.Input<String> referenceName,

  /// Credential reference type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'referenceName': referenceName, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      referenceName: pulumi.decodeInput(
        map['referenceName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
