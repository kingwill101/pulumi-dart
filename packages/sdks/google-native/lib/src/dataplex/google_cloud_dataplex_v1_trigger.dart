// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_trigger_schedule.dart';

/// DataScan scheduling and trigger settings.
class const GoogleCloudDataplexV1Trigger({
  /// The scan runs once via RunDataScan API.
  final pulumi.Input<Map<String, dynamic>?>? onDemand,

  /// The scan is scheduled to run periodically.
  final pulumi.Input<GoogleCloudDataplexV1TriggerSchedule?>? schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'onDemand': ?onDemand,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1TriggerSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      onDemand: pulumi.decodeOptionalInput(
        map['onDemand'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        GoogleCloudDataplexV1TriggerSchedule.fromMap,
      ),
    );
  }
}
