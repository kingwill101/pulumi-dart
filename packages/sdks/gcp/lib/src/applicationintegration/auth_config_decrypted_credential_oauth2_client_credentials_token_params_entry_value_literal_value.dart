// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthConfigDecryptedCredentialOauth2ClientCredentialsTokenParamsEntryValueLiteralValue({
  /// String.
  final pulumi.Input<String?>? stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'stringValue': ?stringValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stringValue: pulumi.decodeOptionalInput(
        map['stringValue'],
        pulumi.decodeString,
      ),
    );
  }
}
