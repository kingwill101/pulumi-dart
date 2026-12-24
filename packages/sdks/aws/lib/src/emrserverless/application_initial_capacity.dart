// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_initial_capacity_initial_capacity_config.dart';

class const ApplicationInitialCapacity({
  /// The initial capacity configuration per worker.
  final pulumi.Input<ApplicationInitialCapacityInitialCapacityConfig?>?
  initialCapacityConfig,

  /// The worker type for an analytics framework. For Spark applications, the key can either be set to `Driver` or `Executor`. For Hive applications, it can be set to `HiveDriver` or `TezTask`.
  required final pulumi.Input<String> initialCapacityType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'initialCapacityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationInitialCapacityInitialCapacityConfig,
            Map<String, dynamic>
          >(initialCapacityConfig, (value) => value.toMap()),
      'initialCapacityType': initialCapacityType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initialCapacityConfig: pulumi.decodeOptionalObjectInput(
        map['initialCapacityConfig'],
        ApplicationInitialCapacityInitialCapacityConfig.fromMap,
      ),
      initialCapacityType: pulumi.decodeInput(
        map['initialCapacityType'],
        pulumi.decodeString,
      ),
    );
  }
}
