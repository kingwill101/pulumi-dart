// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReportSummaryGroupFindingPreferenceSetFindingMachinePreferenceRegionPreference({
  /// (Output)
  /// A list of preferred regions,
  /// ordered by the most preferred region first.
  /// Set only valid Google Cloud region names.
  /// See https://cloud.google.com/compute/docs/regions-zones
  /// for available regions.
  final pulumi.Input<List<String>?>? preferredRegions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'preferredRegions': ?preferredRegions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preferredRegions: pulumi.decodeOptionalInput(
        map['preferredRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
