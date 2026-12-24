// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_trigger_build_source_repo_source.dart';
import 'get_trigger_build_source_storage_source.dart';

class const GetTriggerBuildSource({
  /// Location of the source in a Google Cloud Source Repository.
  required final pulumi.Input<List<GetTriggerBuildSourceRepoSource>>
  repoSources,

  /// Location of the source in an archive file in Google Cloud Storage.
  required final pulumi.Input<List<GetTriggerBuildSourceStorageSource>>
  storageSources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'repoSources':
          pulumi.Input.mapInputValue<
            List<GetTriggerBuildSourceRepoSource>,
            List<Map<String, dynamic>>
          >(
            repoSources,
            (value) =>
                pulumi.Input.encodeList<
                  GetTriggerBuildSourceRepoSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageSources':
          pulumi.Input.mapInputValue<
            List<GetTriggerBuildSourceStorageSource>,
            List<Map<String, dynamic>>
          >(
            storageSources,
            (value) =>
                pulumi.Input.encodeList<
                  GetTriggerBuildSourceStorageSource,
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
          GetTriggerBuildSourceRepoSource.fromMap,
        ),
      ),
      storageSources: pulumi.decodeInput(
        map['storageSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTriggerBuildSourceStorageSource.fromMap,
        ),
      ),
    );
  }
}
