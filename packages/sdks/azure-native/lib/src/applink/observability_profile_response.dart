// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metrics_profile_response.dart';

/// AppLinkMember observability profile
class const ObservabilityProfileResponse({
  /// Metrics configuration
  final pulumi.Input<MetricsProfileResponse?>? metrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metrics':
          ?pulumi.Input.mapOptionalInputValue<
            MetricsProfileResponse,
            Map<String, dynamic>
          >(metrics, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metrics: pulumi.decodeOptionalObjectInput(
        map['metrics'],
        MetricsProfileResponse.fromMap,
      ),
    );
  }
}
