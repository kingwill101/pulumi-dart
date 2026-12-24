// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_observatory_scheduled_test_observatory_scheduled_test_args_doc}
/// The set of arguments for ObservatoryScheduledTest.
/// {@endtemplate}
/// {@macro pulumi_index_observatory_scheduled_test_observatory_scheduled_test_args_doc}
class const ObservatoryScheduledTestArgs({
  /// The frequency of the scheduled test. Defaults to WEEKLY for free plans, DAILY for paid plans.
  /// Available values: "DAILY", "WEEKLY".
  final pulumi.Input<String?>? frequency,

  /// A test region.
  /// Available values: "asia-east1", "asia-northeast1", "asia-northeast2", "asia-south1", "asia-southeast1", "australia-southeast1", "europe-north1", "europe-southwest1", "europe-west1", "europe-west2", "europe-west3", "europe-west4", "europe-west8", "europe-west9", "me-west1", "southamerica-east1", "us-central1", "us-east1", "us-east4", "us-south1", "us-west1".
  final pulumi.Input<String?>? region,

  /// A URL.
  required final pulumi.Input<String> url,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequency': ?frequency,
      'region': ?region,
      'url': url,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
