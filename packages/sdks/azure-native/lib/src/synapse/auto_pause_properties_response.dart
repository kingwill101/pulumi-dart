// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Auto-pausing properties of a Big Data pool powered by Apache Spark
class const AutoPausePropertiesResponse({
  /// Number of minutes of idle time before the Big Data pool is automatically paused.
  final pulumi.Input<int?>? delayInMinutes,

  /// Whether auto-pausing is enabled for the Big Data pool.
  final pulumi.Input<bool?>? enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delayInMinutes': ?delayInMinutes,
      'enabled': ?enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delayInMinutes: pulumi.decodeOptionalInput(
        map['delayInMinutes'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
