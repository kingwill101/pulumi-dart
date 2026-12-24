// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The user preferences relating to target regions.
class const RegionPreferencesResponseMigrationcenterV1alpha1({
  /// A list of preferred regions, ordered by the most preferred region first. Set only valid Google Cloud region names. See https://cloud.google.com/compute/docs/regions-zones for available regions.
  required final pulumi.Input<List<String>> preferredRegions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'preferredRegions': preferredRegions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preferredRegions: pulumi.decodeInput(
        map['preferredRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
