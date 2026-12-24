// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetControlOrganizationIntelligenceConfigFilterExcludedCloudStorageBucket({
  /// List of bucket id regexes to exclude in the storage intelligence plan.
  required final pulumi.Input<List<String>> bucketIdRegexes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucketIdRegexes': bucketIdRegexes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketIdRegexes: pulumi.decodeInput(
        map['bucketIdRegexes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
