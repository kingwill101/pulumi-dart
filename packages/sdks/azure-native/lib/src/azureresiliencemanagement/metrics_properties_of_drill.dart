// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'associated_identity.dart';
import 'metrics_to_track.dart';

/// Metrics properties.
class const MetricsPropertiesOfDrill({
  /// Identity to use for metrics operations.
  required final pulumi.Input<AssociatedIdentity> identity,

  /// Metrics associated with this Drill. These will be tracked through the Drill Run.
  required final pulumi.Input<List<MetricsToTrack>> metricsToTrack,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          pulumi.Input.mapInputValue<AssociatedIdentity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'metricsToTrack':
          pulumi.Input.mapInputValue<
            List<MetricsToTrack>,
            List<Map<String, dynamic>>
          >(
            metricsToTrack,
            (value) =>
                pulumi.Input.encodeList<MetricsToTrack, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeObjectInput(
        map['identity'],
        AssociatedIdentity.fromMap,
      ),
      metricsToTrack: pulumi.decodeInput(
        map['metricsToTrack'],
        (value) => pulumi.decodeObjectList(value, MetricsToTrack.fromMap),
      ),
    );
  }
}
