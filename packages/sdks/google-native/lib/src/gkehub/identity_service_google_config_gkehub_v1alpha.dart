// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for the Google Plugin Auth flow.
class const IdentityServiceGoogleConfigGkehubV1alpha({
  /// Disable automatic configuration of Google Plugin on supported platforms.
  final pulumi.Input<bool?>? disable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disable': ?disable};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disable: pulumi.decodeOptionalInput(map['disable'], pulumi.decodeBool),
    );
  }
}
