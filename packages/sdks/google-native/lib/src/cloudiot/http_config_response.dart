// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration of the HTTP bridge for a device registry.
class const HttpConfigResponse({
  /// If enabled, allows devices to use DeviceService via the HTTP protocol. Otherwise, any requests to DeviceService will fail for this registry.
  required final pulumi.Input<String> httpEnabledState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'httpEnabledState': httpEnabledState};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpEnabledState: pulumi.decodeInput(
        map['httpEnabledState'],
        pulumi.decodeString,
      ),
    );
  }
}
