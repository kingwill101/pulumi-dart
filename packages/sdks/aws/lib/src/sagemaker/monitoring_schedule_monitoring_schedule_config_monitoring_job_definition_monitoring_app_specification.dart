// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringAppSpecification({
  /// List of arguments for the container used to run the monitoring job.
  final pulumi.Input<List<String>?>? containerArguments,

  /// Entrypoint for the container used to run the monitoring job.
  final pulumi.Input<List<String>?>? containerEntrypoints,

  /// Container image to be run by the monitoring job.
  required final pulumi.Input<String> imageUri,

  /// Script that is called after analysis has been performed.
  final pulumi.Input<String?>? postAnalyticsProcessorSourceUri,

  /// Script that is called per row prior to running analysis.
  final pulumi.Input<String?>? recordPreprocessorSourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerArguments': ?containerArguments,
      'containerEntrypoints': ?containerEntrypoints,
      'imageUri': imageUri,
      'postAnalyticsProcessorSourceUri': ?postAnalyticsProcessorSourceUri,
      'recordPreprocessorSourceUri': ?recordPreprocessorSourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerArguments: pulumi.decodeOptionalInput(
        map['containerArguments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containerEntrypoints: pulumi.decodeOptionalInput(
        map['containerEntrypoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      imageUri: pulumi.decodeInput(map['imageUri'], pulumi.decodeString),
      postAnalyticsProcessorSourceUri: pulumi.decodeOptionalInput(
        map['postAnalyticsProcessorSourceUri'],
        pulumi.decodeString,
      ),
      recordPreprocessorSourceUri: pulumi.decodeOptionalInput(
        map['recordPreprocessorSourceUri'],
        pulumi.decodeString,
      ),
    );
  }
}
