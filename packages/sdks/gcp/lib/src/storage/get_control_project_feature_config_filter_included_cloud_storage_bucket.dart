// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetControlProjectFeatureConfigFilterIncludedCloudStorageBucket({
  /// The names of the buckets to include. For Auto Annotate, regex wildcards aren't
  /// supported, so specify exact bucket names (for example, 'my-bucket'). Each bucket
  /// must already exist in the feature configuration's project. Up to 1,000 buckets can
  /// be specified.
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
