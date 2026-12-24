// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the ICMP configuration.
class const ConnectionMonitorIcmpConfigurationResponse({
  /// Value indicating whether path evaluation with trace route should be disabled.
  final pulumi.Input<bool?>? disableTraceRoute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disableTraceRoute': ?disableTraceRoute};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableTraceRoute: pulumi.decodeOptionalInput(
        map['disableTraceRoute'],
        pulumi.decodeBool,
      ),
    );
  }
}
