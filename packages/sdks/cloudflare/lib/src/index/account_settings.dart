// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountSettings({
  /// Sets an abuse contact email to notify for abuse reports.
  final pulumi.Input<String?>? abuseContactEmail,

  /// Indicates whether membership in this account requires that
  /// Two-Factor Authentication is enabled
  final pulumi.Input<bool?>? enforceTwofactor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abuseContactEmail': ?abuseContactEmail,
      'enforceTwofactor': ?enforceTwofactor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abuseContactEmail: pulumi.decodeOptionalInput(
        map['abuseContactEmail'],
        pulumi.decodeString,
      ),
      enforceTwofactor: pulumi.decodeOptionalInput(
        map['enforceTwofactor'],
        pulumi.decodeBool,
      ),
    );
  }
}
