// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repo_source_response_cloudfunctions_v2alpha.dart';
import 'storage_source_response_cloudfunctions_v2alpha.dart';

/// Provenance of the source. Ways to find the original source, or verify that some source was used for this build.
class const SourceProvenanceResponseCloudfunctionsV2alpha({
  /// A copy of the build's `source.git_uri`, if exists, with any commits resolved.
  required final pulumi.Input<String> gitUri,

  /// A copy of the build's `source.repo_source`, if exists, with any revisions resolved.
  required final pulumi.Input<RepoSourceResponseCloudfunctionsV2alpha>
  resolvedRepoSource,

  /// A copy of the build's `source.storage_source`, if exists, with any generations resolved.
  required final pulumi.Input<StorageSourceResponseCloudfunctionsV2alpha>
  resolvedStorageSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gitUri': gitUri,
      'resolvedRepoSource':
          pulumi.Input.mapInputValue<
            RepoSourceResponseCloudfunctionsV2alpha,
            Map<String, dynamic>
          >(resolvedRepoSource, (value) => value.toMap()),
      'resolvedStorageSource':
          pulumi.Input.mapInputValue<
            StorageSourceResponseCloudfunctionsV2alpha,
            Map<String, dynamic>
          >(resolvedStorageSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gitUri: pulumi.decodeInput(map['gitUri'], pulumi.decodeString),
      resolvedRepoSource: pulumi.decodeObjectInput(
        map['resolvedRepoSource'],
        RepoSourceResponseCloudfunctionsV2alpha.fromMap,
      ),
      resolvedStorageSource: pulumi.decodeObjectInput(
        map['resolvedStorageSource'],
        StorageSourceResponseCloudfunctionsV2alpha.fromMap,
      ),
    );
  }
}
