// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'signal_history_data_point_response.dart';

/// Result data returned by getEntitySignalHistory.
class const GetEntitySignalHistoryResult({
  /// Name of the entity
  final String? entityName,

  /// Signal history data points
  final List<SignalHistoryDataPointResponse>? history,

  /// Name of the signal
  final String? signalName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entityName': ?entityName,
      'history': ?switch (history) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SignalHistoryDataPointResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'signalName': ?signalName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityName: pulumi.decodeOptional(map['entityName'], pulumi.decodeString),
      history: pulumi.decodeOptional(
        map['history'],
        (value) => pulumi.decodeObjectList(
          value,
          SignalHistoryDataPointResponse.fromMap,
        ),
      ),
      signalName: pulumi.decodeOptional(map['signalName'], pulumi.decodeString),
    );
  }
}
