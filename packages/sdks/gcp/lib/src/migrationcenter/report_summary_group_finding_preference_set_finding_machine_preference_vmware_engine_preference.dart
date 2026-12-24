// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReportSummaryGroupFindingPreferenceSetFindingMachinePreferenceVmwareEnginePreference({
  /// (Output)
  /// Commitment plan to consider when calculating costs for virtual machine
  /// insights and recommendations.
  /// If you are unsure which value to set, a 3 year commitment plan is often a
  /// good value to start with.
  /// Possible values:
  /// ON_DEMAND
  /// COMMITMENT_1_YEAR_MONTHLY_PAYMENTS
  /// COMMITMENT_3_YEAR_MONTHLY_PAYMENTS
  /// COMMITMENT_1_YEAR_UPFRONT_PAYMENT
  /// COMMITMENT_3_YEAR_UPFRONT_PAYMENT
  final pulumi.Input<String?>? commitmentPlan,

  /// (Output)
  /// CPU overcommit ratio.
  /// Acceptable values are between 1.0 and 8.0, with 0.1 increment.
  final pulumi.Input<double?>? cpuOvercommitRatio,

  /// (Output)
  /// Memory overcommit ratio.
  /// Acceptable values are 1.0, 1.25, 1.5, 1.75 and 2.0.
  final pulumi.Input<double?>? memoryOvercommitRatio,

  /// (Output)
  /// The Deduplication and Compression ratio is based on the logical (Used
  /// Before) space required to store data before applying deduplication and
  /// compression, in relation to the physical (Used After) space required after
  /// applying deduplication and compression. Specifically, the ratio is the Used
  /// Before space divided by the Used After space. For example, if the Used
  /// Before space is 3 GB, but the physical Used After space is 1 GB, the
  /// deduplication and compression ratio is 3x. Acceptable values are
  /// between 1.0 and 4.0.
  final pulumi.Input<double?>? storageDeduplicationCompressionRatio,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commitmentPlan': ?commitmentPlan,
      'cpuOvercommitRatio': ?cpuOvercommitRatio,
      'memoryOvercommitRatio': ?memoryOvercommitRatio,
      'storageDeduplicationCompressionRatio':
          ?storageDeduplicationCompressionRatio,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitmentPlan: pulumi.decodeOptionalInput(
        map['commitmentPlan'],
        pulumi.decodeString,
      ),
      cpuOvercommitRatio: pulumi.decodeOptionalInput(
        map['cpuOvercommitRatio'],
        pulumi.decodeNumber,
      ),
      memoryOvercommitRatio: pulumi.decodeOptionalInput(
        map['memoryOvercommitRatio'],
        pulumi.decodeNumber,
      ),
      storageDeduplicationCompressionRatio: pulumi.decodeOptionalInput(
        map['storageDeduplicationCompressionRatio'],
        pulumi.decodeNumber,
      ),
    );
  }
}
