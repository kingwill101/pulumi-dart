// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MessageBusLoggingConfig({
  /// Optional. The minimum severity of logs that will be sent to Stackdriver/Platform
  /// Telemetry. Logs at severitiy ≥ this value will be sent, unless it is NONE.
  /// Possible values are: `NONE`, `DEBUG`, `INFO`, `NOTICE`, `WARNING`, `ERROR`, `CRITICAL`, `ALERT`, `EMERGENCY`.
  final pulumi.Input<String?>? logSeverity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logSeverity': ?logSeverity};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logSeverity: pulumi.decodeOptionalInput(
        map['logSeverity'],
        pulumi.decodeString,
      ),
    );
  }
}
