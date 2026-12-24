// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connectors_diagnostics_logs_response.dart';

/// AkriConnectorTemplateDiagnostics properties.
class const AkriConnectorTemplateDiagnosticsResponse({
  /// The log settings for the Connector template.
  required final pulumi.Input<AkriConnectorsDiagnosticsLogsResponse> logs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logs':
          pulumi.Input.mapInputValue<
            AkriConnectorsDiagnosticsLogsResponse,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logs: pulumi.decodeObjectInput(
        map['logs'],
        AkriConnectorsDiagnosticsLogsResponse.fromMap,
      ),
    );
  }
}
