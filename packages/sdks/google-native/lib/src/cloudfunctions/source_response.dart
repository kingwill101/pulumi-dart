// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repo_source_response.dart';
import 'storage_source_response.dart';

/// The location of the function source code.
class const SourceResponse({
  /// If provided, get the source from GitHub repository. This option is valid only for GCF 1st Gen function. Example: https://github.com///blob//
  required final pulumi.Input<String> gitUri,

  /// If provided, get the source from this location in a Cloud Source Repository.
  required final pulumi.Input<RepoSourceResponse> repoSource,

  /// If provided, get the source from this location in Google Cloud Storage.
  required final pulumi.Input<StorageSourceResponse> storageSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gitUri': gitUri,
      'repoSource':
          pulumi.Input.mapInputValue<RepoSourceResponse, Map<String, dynamic>>(
            repoSource,
            (value) => value.toMap(),
          ),
      'storageSource':
          pulumi.Input.mapInputValue<
            StorageSourceResponse,
            Map<String, dynamic>
          >(storageSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gitUri: pulumi.decodeInput(map['gitUri'], pulumi.decodeString),
      repoSource: pulumi.decodeObjectInput(
        map['repoSource'],
        RepoSourceResponse.fromMap,
      ),
      storageSource: pulumi.decodeObjectInput(
        map['storageSource'],
        StorageSourceResponse.fromMap,
      ),
    );
  }
}
