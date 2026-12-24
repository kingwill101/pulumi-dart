// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDiscoveryConfigTargetCloudStorageTargetFilterCollectionIncludeRegexesPatternCloudStorageRegex({
  /// Regex to test the bucket name against. If empty, all buckets match. Example: "marketing2021" or "(marketing)\d{4}" will both match the bucket gs://marketing2021
  final pulumi.Input<String?>? bucketNameRegex,

  /// For organizations, if unset, will match all projects.
  final pulumi.Input<String?>? projectIdRegex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketNameRegex': ?bucketNameRegex,
      'projectIdRegex': ?projectIdRegex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketNameRegex: pulumi.decodeOptionalInput(
        map['bucketNameRegex'],
        pulumi.decodeString,
      ),
      projectIdRegex: pulumi.decodeOptionalInput(
        map['projectIdRegex'],
        pulumi.decodeString,
      ),
    );
  }
}
