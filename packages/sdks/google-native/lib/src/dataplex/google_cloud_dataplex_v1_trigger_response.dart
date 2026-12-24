// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_trigger_schedule_response.dart';

/// DataScan scheduling and trigger settings.
class const GoogleCloudDataplexV1TriggerResponse({
  /// The scan runs once via RunDataScan API.
  required final pulumi.Input<Map<String, dynamic>> onDemand,

  /// The scan is scheduled to run periodically.
  required final pulumi.Input<GoogleCloudDataplexV1TriggerScheduleResponse>
  schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'onDemand': onDemand,
      'schedule':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1TriggerScheduleResponse,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      onDemand: pulumi.decodeInput(
        map['onDemand'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      schedule: pulumi.decodeObjectInput(
        map['schedule'],
        GoogleCloudDataplexV1TriggerScheduleResponse.fromMap,
      ),
    );
  }
}
