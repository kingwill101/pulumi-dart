// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connected_repository_response.dart';
import 'git_source_response.dart';
import 'repo_source_response.dart';
import 'storage_source_manifest_response.dart';
import 'storage_source_response.dart';

/// Provenance of the source. Ways to find the original source, or verify that some source was used for this build.
class const SourceProvenanceResponse({
  /// Hash(es) of the build source, which can be used to verify that the original source integrity was maintained in the build. Note that `FileHashes` will only be populated if `BuildOptions` has requested a `SourceProvenanceHash`. The keys to this map are file paths used as build source and the values contain the hash values for those files. If the build source came in a single package such as a gzipped tarfile (`.tar.gz`), the `FileHash` will be for the single path to that file.
  required final pulumi.Input<Map<String, String>> fileHashes,

  /// A copy of the build's `source.connected_repository`, if exists, with any revisions resolved.
  required final pulumi.Input<ConnectedRepositoryResponse>
  resolvedConnectedRepository,

  /// A copy of the build's `source.git_source`, if exists, with any revisions resolved.
  required final pulumi.Input<GitSourceResponse> resolvedGitSource,

  /// A copy of the build's `source.repo_source`, if exists, with any revisions resolved.
  required final pulumi.Input<RepoSourceResponse> resolvedRepoSource,

  /// A copy of the build's `source.storage_source`, if exists, with any generations resolved.
  required final pulumi.Input<StorageSourceResponse> resolvedStorageSource,

  /// A copy of the build's `source.storage_source_manifest`, if exists, with any revisions resolved. This feature is in Preview.
  required final pulumi.Input<StorageSourceManifestResponse>
  resolvedStorageSourceManifest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileHashes': fileHashes,
      'resolvedConnectedRepository':
          pulumi.Input.mapInputValue<
            ConnectedRepositoryResponse,
            Map<String, dynamic>
          >(resolvedConnectedRepository, (value) => value.toMap()),
      'resolvedGitSource':
          pulumi.Input.mapInputValue<GitSourceResponse, Map<String, dynamic>>(
            resolvedGitSource,
            (value) => value.toMap(),
          ),
      'resolvedRepoSource':
          pulumi.Input.mapInputValue<RepoSourceResponse, Map<String, dynamic>>(
            resolvedRepoSource,
            (value) => value.toMap(),
          ),
      'resolvedStorageSource':
          pulumi.Input.mapInputValue<
            StorageSourceResponse,
            Map<String, dynamic>
          >(resolvedStorageSource, (value) => value.toMap()),
      'resolvedStorageSourceManifest':
          pulumi.Input.mapInputValue<
            StorageSourceManifestResponse,
            Map<String, dynamic>
          >(resolvedStorageSourceManifest, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileHashes: pulumi.decodeInput(
        map['fileHashes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resolvedConnectedRepository: pulumi.decodeObjectInput(
        map['resolvedConnectedRepository'],
        ConnectedRepositoryResponse.fromMap,
      ),
      resolvedGitSource: pulumi.decodeObjectInput(
        map['resolvedGitSource'],
        GitSourceResponse.fromMap,
      ),
      resolvedRepoSource: pulumi.decodeObjectInput(
        map['resolvedRepoSource'],
        RepoSourceResponse.fromMap,
      ),
      resolvedStorageSource: pulumi.decodeObjectInput(
        map['resolvedStorageSource'],
        StorageSourceResponse.fromMap,
      ),
      resolvedStorageSourceManifest: pulumi.decodeObjectInput(
        map['resolvedStorageSourceManifest'],
        StorageSourceManifestResponse.fromMap,
      ),
    );
  }
}
