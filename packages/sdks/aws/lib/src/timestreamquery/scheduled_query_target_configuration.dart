// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_query_target_configuration_timestream_configuration.dart';

class const ScheduledQueryTargetConfiguration({
  /// Configuration block for information needed to write data into the Timestream database and table. See below.
  required final pulumi.Input<
    ScheduledQueryTargetConfigurationTimestreamConfiguration
  >
  timestreamConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'timestreamConfiguration':
          pulumi.Input.mapInputValue<
            ScheduledQueryTargetConfigurationTimestreamConfiguration,
            Map<String, dynamic>
          >(timestreamConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      timestreamConfiguration: pulumi.decodeObjectInput(
        map['timestreamConfiguration'],
        ScheduledQueryTargetConfigurationTimestreamConfiguration.fromMap,
      ),
    );
  }
}
