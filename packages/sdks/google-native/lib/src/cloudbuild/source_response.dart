// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connected_repository_response.dart';
import 'git_source_response.dart';
import 'repo_source_response.dart';
import 'storage_source_manifest_response.dart';
import 'storage_source_response.dart';

/// Location of the source in a supported storage service.
class const SourceResponse({
  /// Optional. If provided, get the source from this 2nd-gen Google Cloud Build repository resource.
  required final pulumi.Input<ConnectedRepositoryResponse> connectedRepository,

  /// If provided, get the source from this Git repository.
  required final pulumi.Input<GitSourceResponse> gitSource,

  /// If provided, get the source from this location in a Cloud Source Repository.
  required final pulumi.Input<RepoSourceResponse> repoSource,

  /// If provided, get the source from this location in Cloud Storage.
  required final pulumi.Input<StorageSourceResponse> storageSource,

  /// If provided, get the source from this manifest in Cloud Storage. This feature is in Preview; see description [here](https://github.com/GoogleCloudPlatform/cloud-builders/tree/master/gcs-fetcher).
  required final pulumi.Input<StorageSourceManifestResponse>
  storageSourceManifest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedRepository':
          pulumi.Input.mapInputValue<
            ConnectedRepositoryResponse,
            Map<String, dynamic>
          >(connectedRepository, (value) => value.toMap()),
      'gitSource':
          pulumi.Input.mapInputValue<GitSourceResponse, Map<String, dynamic>>(
            gitSource,
            (value) => value.toMap(),
          ),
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
      'storageSourceManifest':
          pulumi.Input.mapInputValue<
            StorageSourceManifestResponse,
            Map<String, dynamic>
          >(storageSourceManifest, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedRepository: pulumi.decodeObjectInput(
        map['connectedRepository'],
        ConnectedRepositoryResponse.fromMap,
      ),
      gitSource: pulumi.decodeObjectInput(
        map['gitSource'],
        GitSourceResponse.fromMap,
      ),
      repoSource: pulumi.decodeObjectInput(
        map['repoSource'],
        RepoSourceResponse.fromMap,
      ),
      storageSource: pulumi.decodeObjectInput(
        map['storageSource'],
        StorageSourceResponse.fromMap,
      ),
      storageSourceManifest: pulumi.decodeObjectInput(
        map['storageSourceManifest'],
        StorageSourceManifestResponse.fromMap,
      ),
    );
  }
}
