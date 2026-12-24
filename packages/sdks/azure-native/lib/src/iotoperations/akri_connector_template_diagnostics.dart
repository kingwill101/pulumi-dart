// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connectors_diagnostics_logs.dart';

/// AkriConnectorTemplateDiagnostics properties.
class const AkriConnectorTemplateDiagnostics({
  /// The log settings for the Connector template.
  required final pulumi.Input<AkriConnectorsDiagnosticsLogs> logs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logs':
          pulumi.Input.mapInputValue<
            AkriConnectorsDiagnosticsLogs,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logs: pulumi.decodeObjectInput(
        map['logs'],
        AkriConnectorsDiagnosticsLogs.fromMap,
      ),
    );
  }
}
