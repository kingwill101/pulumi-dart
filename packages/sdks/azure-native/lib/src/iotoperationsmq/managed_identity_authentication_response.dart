// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed identity authentication details.
class const ManagedIdentityAuthenticationResponse({
  /// Token audience.
  required final pulumi.Input<String> audience,

  /// Arc Extension name.
  final pulumi.Input<String?>? extensionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audience': audience,
      'extensionName': ?extensionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audience: pulumi.decodeInput(map['audience'], pulumi.decodeString),
      extensionName: pulumi.decodeOptionalInput(
        map['extensionName'],
        pulumi.decodeString,
      ),
    );
  }
}
