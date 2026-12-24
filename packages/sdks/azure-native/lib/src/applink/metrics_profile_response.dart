// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AppLinkMember metrics profile
class const MetricsProfileResponse({
  /// Metrics endpoint URL
  required final pulumi.Input<String> metricsEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'metricsEndpoint': metricsEndpoint};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricsEndpoint: pulumi.decodeInput(
        map['metricsEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
