// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_initial_capacity_initial_capacity_config_worker_configuration.dart';

class const ApplicationInitialCapacityInitialCapacityConfig({
  /// The resource configuration of the initial capacity configuration.
  final pulumi.Input<
    ApplicationInitialCapacityInitialCapacityConfigWorkerConfiguration?
  >?
  workerConfiguration,

  /// The number of workers in the initial capacity configuration.
  required final pulumi.Input<int> workerCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'workerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationInitialCapacityInitialCapacityConfigWorkerConfiguration,
            Map<String, dynamic>
          >(workerConfiguration, (value) => value.toMap()),
      'workerCount': workerCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workerConfiguration: pulumi.decodeOptionalObjectInput(
        map['workerConfiguration'],
        ApplicationInitialCapacityInitialCapacityConfigWorkerConfiguration
            .fromMap,
      ),
      workerCount: pulumi.decodeInput(map['workerCount'], pulumi.decodeInt),
    );
  }
}
