// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Account key datastore credentials configuration.
class const AccountKeyDatastoreCredentialsResponse({
  /// Enum to determine the datastore credentials type.
  /// Expected value is 'AccountKey'.
  required final pulumi.Input<String> credentialsType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'credentialsType': credentialsType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialsType: pulumi.decodeInput(
        map['credentialsType'],
        pulumi.decodeString,
      ),
    );
  }
}
