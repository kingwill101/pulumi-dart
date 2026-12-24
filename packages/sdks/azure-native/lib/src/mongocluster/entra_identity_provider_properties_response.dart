// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Microsoft Entra ID provider properties.
class const EntraIdentityProviderPropertiesResponse({
  /// The principal type of the user.
  required final pulumi.Input<String> principalType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'principalType': principalType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalType: pulumi.decodeInput(
        map['principalType'],
        pulumi.decodeString,
      ),
    );
  }
}
