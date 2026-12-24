// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_type_date_response_policysimulator_v1beta1.dart';

/// Summary statistics about the replayed log entries.
class const GoogleCloudPolicysimulatorV1beta1ReplayResultsSummaryResponse({
  /// The number of replayed log entries with a difference between baseline and simulated policies.
  required final pulumi.Input<int> differenceCount,

  /// The number of log entries that could not be replayed.
  required final pulumi.Input<int> errorCount,

  /// The total number of log entries replayed.
  required final pulumi.Input<int> logCount,

  /// The date of the newest log entry replayed.
  required final pulumi.Input<GoogleTypeDateResponsePolicysimulatorV1beta1>
  newestDate,

  /// The date of the oldest log entry replayed.
  required final pulumi.Input<GoogleTypeDateResponsePolicysimulatorV1beta1>
  oldestDate,

  /// The number of replayed log entries with no difference between baseline and simulated policies.
  required final pulumi.Input<int> unchangedCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'differenceCount': differenceCount,
      'errorCount': errorCount,
      'logCount': logCount,
      'newestDate':
          pulumi.Input.mapInputValue<
            GoogleTypeDateResponsePolicysimulatorV1beta1,
            Map<String, dynamic>
          >(newestDate, (value) => value.toMap()),
      'oldestDate':
          pulumi.Input.mapInputValue<
            GoogleTypeDateResponsePolicysimulatorV1beta1,
            Map<String, dynamic>
          >(oldestDate, (value) => value.toMap()),
      'unchangedCount': unchangedCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      differenceCount: pulumi.decodeInput(
        map['differenceCount'],
        pulumi.decodeInt,
      ),
      errorCount: pulumi.decodeInput(map['errorCount'], pulumi.decodeInt),
      logCount: pulumi.decodeInput(map['logCount'], pulumi.decodeInt),
      newestDate: pulumi.decodeObjectInput(
        map['newestDate'],
        GoogleTypeDateResponsePolicysimulatorV1beta1.fromMap,
      ),
      oldestDate: pulumi.decodeObjectInput(
        map['oldestDate'],
        GoogleTypeDateResponsePolicysimulatorV1beta1.fromMap,
      ),
      unchangedCount: pulumi.decodeInput(
        map['unchangedCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
