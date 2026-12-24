// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DbSystemPropertiesDataCollectionOptions({
  /// Indicates whether to enable data collection for diagnostics.
  final pulumi.Input<bool?>? isDiagnosticsEventsEnabled,

  /// Indicates whether to enable incident logs and trace collection.
  final pulumi.Input<bool?>? isIncidentLogsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isDiagnosticsEventsEnabled': ?isDiagnosticsEventsEnabled,
      'isIncidentLogsEnabled': ?isIncidentLogsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isDiagnosticsEventsEnabled: pulumi.decodeOptionalInput(
        map['isDiagnosticsEventsEnabled'],
        pulumi.decodeBool,
      ),
      isIncidentLogsEnabled: pulumi.decodeOptionalInput(
        map['isIncidentLogsEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
