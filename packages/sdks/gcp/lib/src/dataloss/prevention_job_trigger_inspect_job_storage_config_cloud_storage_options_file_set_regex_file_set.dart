// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionJobTriggerInspectJobStorageConfigCloudStorageOptionsFileSetRegexFileSet({
  /// The name of a Cloud Storage bucket.
  required final pulumi.Input<String> bucketName,

  /// A list of regular expressions matching file paths to exclude. All files in the bucket that match at
  /// least one of these regular expressions will be excluded from the scan.
  final pulumi.Input<List<String>?>? excludeRegexes,

  /// A list of regular expressions matching file paths to include. All files in the bucket
  /// that match at least one of these regular expressions will be included in the set of files,
  /// except for those that also match an item in excludeRegex. Leaving this field empty will
  /// match all files by default (this is equivalent to including .* in the list)
  final pulumi.Input<List<String>?>? includeRegexes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'excludeRegexes': ?excludeRegexes,
      'includeRegexes': ?includeRegexes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      excludeRegexes: pulumi.decodeOptionalInput(
        map['excludeRegexes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeRegexes: pulumi.decodeOptionalInput(
        map['includeRegexes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
