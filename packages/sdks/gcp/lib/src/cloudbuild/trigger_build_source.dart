// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_build_source_repo_source.dart';
import 'trigger_build_source_storage_source.dart';

class const TriggerBuildSource({
  /// Location of the source in a Google Cloud Source Repository.
  /// Structure is documented below.
  final pulumi.Input<TriggerBuildSourceRepoSource?>? repoSource,

  /// Location of the source in an archive file in Google Cloud Storage.
  /// Structure is documented below.
  final pulumi.Input<TriggerBuildSourceStorageSource?>? storageSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'repoSource':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerBuildSourceRepoSource,
            Map<String, dynamic>
          >(repoSource, (value) => value.toMap()),
      'storageSource':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerBuildSourceStorageSource,
            Map<String, dynamic>
          >(storageSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      repoSource: pulumi.decodeOptionalObjectInput(
        map['repoSource'],
        TriggerBuildSourceRepoSource.fromMap,
      ),
      storageSource: pulumi.decodeOptionalObjectInput(
        map['storageSource'],
        TriggerBuildSourceStorageSource.fromMap,
      ),
    );
  }
}
