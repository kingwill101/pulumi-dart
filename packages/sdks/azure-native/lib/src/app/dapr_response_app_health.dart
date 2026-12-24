// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dapr application health check configuration
class const DaprResponseAppHealth({
  /// Boolean indicating if the health probe is enabled
  final pulumi.Input<bool?>? enabled,

  /// Path for the health probe
  final pulumi.Input<String?>? path,

  /// Interval for the health probe in seconds
  final pulumi.Input<int?>? probeIntervalSeconds,

  /// Timeout for the health probe in milliseconds
  final pulumi.Input<int?>? probeTimeoutMilliseconds,

  /// Threshold for the health probe
  final pulumi.Input<int?>? threshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'path': ?path,
      'probeIntervalSeconds': ?probeIntervalSeconds,
      'probeTimeoutMilliseconds': ?probeTimeoutMilliseconds,
      'threshold': ?threshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      probeIntervalSeconds: pulumi.decodeOptionalInput(
        map['probeIntervalSeconds'],
        pulumi.decodeInt,
      ),
      probeTimeoutMilliseconds: pulumi.decodeOptionalInput(
        map['probeTimeoutMilliseconds'],
        pulumi.decodeInt,
      ),
      threshold: pulumi.decodeOptionalInput(map['threshold'], pulumi.decodeInt),
    );
  }
}
