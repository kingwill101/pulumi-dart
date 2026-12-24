// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Keytab used for authenticate with Active Directory.
class const KeytabInformation({
  /// A base64-encoded keytab.
  final pulumi.Input<String?>? keytab,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keytab': ?keytab};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keytab: pulumi.decodeOptionalInput(map['keytab'], pulumi.decodeString),
    );
  }
}
