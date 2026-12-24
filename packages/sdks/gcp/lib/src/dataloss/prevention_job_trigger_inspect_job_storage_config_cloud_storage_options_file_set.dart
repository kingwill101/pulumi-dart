// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_job_trigger_inspect_job_storage_config_cloud_storage_options_file_set_regex_file_set.dart';

class const PreventionJobTriggerInspectJobStorageConfigCloudStorageOptionsFileSet({
  /// The regex-filtered set of files to scan.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionJobTriggerInspectJobStorageConfigCloudStorageOptionsFileSetRegexFileSet?
  >?
  regexFileSet,

  /// The Cloud Storage url of the file(s) to scan, in the format `gs://&lt;bucket&gt;/&lt;path&gt;`. Trailing wildcard
  /// in the path is allowed.
  /// If the url ends in a trailing slash, the bucket or directory represented by the url will be scanned
  /// non-recursively (content in sub-directories will not be scanned). This means that `gs://mybucket/` is
  /// equivalent to `gs://mybucket/*`, and `gs://mybucket/directory/` is equivalent to `gs://mybucket/directory/*`.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'regexFileSet':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionJobTriggerInspectJobStorageConfigCloudStorageOptionsFileSetRegexFileSet,
            Map<String, dynamic>
          >(regexFileSet, (value) => value.toMap()),
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regexFileSet: pulumi.decodeOptionalObjectInput(
        map['regexFileSet'],
        PreventionJobTriggerInspectJobStorageConfigCloudStorageOptionsFileSetRegexFileSet
            .fromMap,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
