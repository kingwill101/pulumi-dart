// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'namespace_event_data_point_response.dart';

/// Defines the event properties.
class const NamespaceEventResponse({
  /// Array of data points that are part of the event. Each data point can have a per-data point configuration.
  final pulumi.Input<List<NamespaceEventDataPointResponse>?>? dataPoints,

  /// Destinations for an event.
  final pulumi.Input<List<dynamic>?>? destinations,

  /// Stringified JSON that contains connector-specific configuration for the event. For OPC UA, this could include configuration like, publishingInterval, samplingInterval, and queueSize.
  final pulumi.Input<String?>? eventConfiguration,

  /// The address of the notifier of the event in the asset (e.g. URL) so that a client can access the event on the asset.
  required final pulumi.Input<String> eventNotifier,

  /// The name of the event.
  required final pulumi.Input<String> name,

  /// URI or type definition ID.
  final pulumi.Input<String?>? typeRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceEventDataPointResponse>,
            List<Map<String, dynamic>>
          >(
            dataPoints,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceEventDataPointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinations': ?destinations,
      'eventConfiguration': ?eventConfiguration,
      'eventNotifier': eventNotifier,
      'name': name,
      'typeRef': ?typeRef,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPoints: pulumi.decodeOptionalInput(
        map['dataPoints'],
        (value) => pulumi.decodeObjectList(
          value,
          NamespaceEventDataPointResponse.fromMap,
        ),
      ),
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      eventConfiguration: pulumi.decodeOptionalInput(
        map['eventConfiguration'],
        pulumi.decodeString,
      ),
      eventNotifier: pulumi.decodeInput(
        map['eventNotifier'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      typeRef: pulumi.decodeOptionalInput(map['typeRef'], pulumi.decodeString),
    );
  }
}
