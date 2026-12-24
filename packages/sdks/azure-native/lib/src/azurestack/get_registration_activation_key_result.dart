// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRegistrationActivationKey.
class const GetRegistrationActivationKeyResult({
  /// Azure Stack activation key.
  final String? activationKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'activationKey': ?activationKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationKey: pulumi.decodeOptional(
        map['activationKey'],
        pulumi.decodeString,
      ),
    );
  }
}
