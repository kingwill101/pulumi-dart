// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Microsoft Entra ID provider properties.
class const EntraIdentityProviderProperties({
  /// The principal type of the user.
  required final pulumi.Input<dynamic> principalType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'principalType': principalType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalType: pulumi.decodeInput(map['principalType'], (value) => value),
    );
  }
}
