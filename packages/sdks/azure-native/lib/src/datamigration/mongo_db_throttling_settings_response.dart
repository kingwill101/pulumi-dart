// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies resource limits for the migration
class const MongoDbThrottlingSettingsResponse({
  /// The maximum number of work items (e.g. collection copies) that will be processed in parallel
  final pulumi.Input<int?>? maxParallelism,

  /// The percentage of CPU time that the migrator will try to avoid using, from 0 to 100
  final pulumi.Input<int?>? minFreeCpu,

  /// The number of megabytes of RAM that the migrator will try to avoid using
  final pulumi.Input<int?>? minFreeMemoryMb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxParallelism': ?maxParallelism,
      'minFreeCpu': ?minFreeCpu,
      'minFreeMemoryMb': ?minFreeMemoryMb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxParallelism: pulumi.decodeOptionalInput(
        map['maxParallelism'],
        pulumi.decodeInt,
      ),
      minFreeCpu: pulumi.decodeOptionalInput(
        map['minFreeCpu'],
        pulumi.decodeInt,
      ),
      minFreeMemoryMb: pulumi.decodeOptionalInput(
        map['minFreeMemoryMb'],
        pulumi.decodeInt,
      ),
    );
  }
}
