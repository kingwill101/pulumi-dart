// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_eventing_runtime_data_status.dart';

class const ConnectionEventingRuntimeData({
  /// Events listener endpoint. The value will populated after provisioning the events listener.
  final pulumi.Input<String?>? eventsListenerEndpoint,

  /// (Output)
  /// Current status of eventing.
  /// Structure is documented below.
  final pulumi.Input<List<ConnectionEventingRuntimeDataStatus>?>? statuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventsListenerEndpoint': ?eventsListenerEndpoint,
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionEventingRuntimeDataStatus>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionEventingRuntimeDataStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventsListenerEndpoint: pulumi.decodeOptionalInput(
        map['eventsListenerEndpoint'],
        pulumi.decodeString,
      ),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionEventingRuntimeDataStatus.fromMap,
        ),
      ),
    );
  }
}
