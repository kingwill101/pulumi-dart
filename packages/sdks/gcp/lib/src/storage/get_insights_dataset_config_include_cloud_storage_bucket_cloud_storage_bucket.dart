// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInsightsDatasetConfigIncludeCloudStorageBucketCloudStorageBucket({
  /// The list of cloud storage bucket names to include in the DatasetConfig.
  /// Exactly one of the bucketName and bucketPrefixRegex should be specified.
  required final pulumi.Input<String> bucketName,

  /// The list of regex patterns for bucket names matching the regex.
  /// Regex should follow the syntax specified in google/re2 on GitHub.
  /// Exactly one of the bucketName and bucketPrefixRegex should be specified.
  required final pulumi.Input<String> bucketPrefixRegex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'bucketPrefixRegex': bucketPrefixRegex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      bucketPrefixRegex: pulumi.decodeInput(
        map['bucketPrefixRegex'],
        pulumi.decodeString,
      ),
    );
  }
}
