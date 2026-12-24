// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_trigger.dart';

/// DataScan execution settings.
class const GoogleCloudDataplexV1DataScanExecutionSpec({
  /// Immutable. The unnested field (of type Date or Timestamp) that contains values which monotonically increase over time.If not specified, a data scan will run for all data in the table.
  final pulumi.Input<String?>? field,

  /// Optional. Spec related to how often and when a scan should be triggered.If not specified, the default is OnDemand, which means the scan will not run until the user calls RunDataScan API.
  final pulumi.Input<GoogleCloudDataplexV1Trigger?>? trigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'field': ?field,
      'trigger':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDataplexV1Trigger,
            Map<String, dynamic>
          >(trigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeOptionalInput(map['field'], pulumi.decodeString),
      trigger: pulumi.decodeOptionalObjectInput(
        map['trigger'],
        GoogleCloudDataplexV1Trigger.fromMap,
      ),
    );
  }
}
