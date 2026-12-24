// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// User identity configuration.
class const UserIdentityResponse({
  /// Enum to determine identity framework.
  /// Expected value is 'UserIdentity'.
  required final pulumi.Input<String> identityType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'identityType': identityType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityType: pulumi.decodeInput(
        map['identityType'],
        pulumi.decodeString,
      ),
    );
  }
}
