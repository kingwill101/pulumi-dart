// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'associated_identity_response.dart';
import 'metrics_to_track_response.dart';

/// Metrics properties.
class const MetricsPropertiesOfDrillResponse({
  /// Identity to use for metrics operations.
  required final pulumi.Input<AssociatedIdentityResponse> identity,

  /// Metrics associated with this Drill. These will be tracked through the Drill Run.
  required final pulumi.Input<List<MetricsToTrackResponse>> metricsToTrack,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          pulumi.Input.mapInputValue<
            AssociatedIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'metricsToTrack':
          pulumi.Input.mapInputValue<
            List<MetricsToTrackResponse>,
            List<Map<String, dynamic>>
          >(
            metricsToTrack,
            (value) =>
                pulumi.Input.encodeList<
                  MetricsToTrackResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeObjectInput(
        map['identity'],
        AssociatedIdentityResponse.fromMap,
      ),
      metricsToTrack: pulumi.decodeInput(
        map['metricsToTrack'],
        (value) =>
            pulumi.decodeObjectList(value, MetricsToTrackResponse.fromMap),
      ),
    );
  }
}
