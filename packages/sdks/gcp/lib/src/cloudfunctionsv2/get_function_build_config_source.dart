// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_function_build_config_source_repo_source.dart';
import 'get_function_build_config_source_storage_source.dart';

class const GetFunctionBuildConfigSource({
  /// If provided, get the source from this location in a Cloud Source Repository.
  required final pulumi.Input<List<GetFunctionBuildConfigSourceRepoSource>>
  repoSources,

  /// If provided, get the source from this location in Google Cloud Storage.
  required final pulumi.Input<List<GetFunctionBuildConfigSourceStorageSource>>
  storageSources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'repoSources':
          pulumi.Input.mapInputValue<
            List<GetFunctionBuildConfigSourceRepoSource>,
            List<Map<String, dynamic>>
          >(
            repoSources,
            (value) =>
                pulumi.Input.encodeList<
                  GetFunctionBuildConfigSourceRepoSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageSources':
          pulumi.Input.mapInputValue<
            List<GetFunctionBuildConfigSourceStorageSource>,
            List<Map<String, dynamic>>
          >(
            storageSources,
            (value) =>
                pulumi.Input.encodeList<
                  GetFunctionBuildConfigSourceStorageSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      repoSources: pulumi.decodeInput(
        map['repoSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionBuildConfigSourceRepoSource.fromMap,
        ),
      ),
      storageSources: pulumi.decodeInput(
        map['storageSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionBuildConfigSourceStorageSource.fromMap,
        ),
      ),
    );
  }
}
