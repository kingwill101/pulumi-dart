// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Per database settings of an elastic pool.
class const ElasticPoolPerDatabaseSettingsResponse({
  /// Auto Pause Delay for per database within pool
  final pulumi.Input<int?>? autoPauseDelay,

  /// The maximum capacity any one database can consume.
  final pulumi.Input<double?>? maxCapacity,

  /// The minimum capacity all databases are guaranteed.
  final pulumi.Input<double?>? minCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoPauseDelay': ?autoPauseDelay,
      'maxCapacity': ?maxCapacity,
      'minCapacity': ?minCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoPauseDelay: pulumi.decodeOptionalInput(
        map['autoPauseDelay'],
        pulumi.decodeInt,
      ),
      maxCapacity: pulumi.decodeOptionalInput(
        map['maxCapacity'],
        pulumi.decodeNumber,
      ),
      minCapacity: pulumi.decodeOptionalInput(
        map['minCapacity'],
        pulumi.decodeNumber,
      ),
    );
  }
}
