// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repo_source.dart';
import 'storage_source.dart';

/// The location of the function source code.
class const Source({
  /// If provided, get the source from GitHub repository. This option is valid only for GCF 1st Gen function. Example: https://github.com///blob//
  final pulumi.Input<String?>? gitUri,

  /// If provided, get the source from this location in a Cloud Source Repository.
  final pulumi.Input<RepoSource?>? repoSource,

  /// If provided, get the source from this location in Google Cloud Storage.
  final pulumi.Input<StorageSource?>? storageSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gitUri': ?gitUri,
      'repoSource':
          ?pulumi.Input.mapOptionalInputValue<RepoSource, Map<String, dynamic>>(
            repoSource,
            (value) => value.toMap(),
          ),
      'storageSource':
          ?pulumi.Input.mapOptionalInputValue<
            StorageSource,
            Map<String, dynamic>
          >(storageSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gitUri: pulumi.decodeOptionalInput(map['gitUri'], pulumi.decodeString),
      repoSource: pulumi.decodeOptionalObjectInput(
        map['repoSource'],
        RepoSource.fromMap,
      ),
      storageSource: pulumi.decodeOptionalObjectInput(
        map['storageSource'],
        StorageSource.fromMap,
      ),
    );
  }
}
