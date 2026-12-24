// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'telemetry_enrichment_timeouts.dart';

/// Input properties used for looking up and filtering TelemetryEnrichment resources.
class const TelemetryEnrichmentState({
  /// ARN of the AWS Resource Explorer managed view created for the telemetry enrichment feature.
  final pulumi.Input<String?>? awsResourceExplorerManagedViewArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<TelemetryEnrichmentTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsResourceExplorerManagedViewArn': ?awsResourceExplorerManagedViewArn,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            TelemetryEnrichmentTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsResourceExplorerManagedViewArn: pulumi.decodeOptionalInput(
        map['awsResourceExplorerManagedViewArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        TelemetryEnrichmentTimeouts.fromMap,
      ),
    );
  }
}
