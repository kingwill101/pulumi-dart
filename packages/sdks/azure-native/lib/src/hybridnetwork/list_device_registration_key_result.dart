// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listDeviceRegistrationKey.
class const ListDeviceRegistrationKeyResult({
  /// The registration key for the device.
  final String? registrationKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'registrationKey': ?registrationKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      registrationKey: pulumi.decodeOptional(
        map['registrationKey'],
        pulumi.decodeString,
      ),
    );
  }
}
