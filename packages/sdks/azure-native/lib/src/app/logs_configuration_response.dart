// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration of Open Telemetry logs
class const LogsConfigurationResponse({
  /// Open telemetry logs destinations
  final pulumi.Input<List<String>?>? destinations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'destinations': ?destinations};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
