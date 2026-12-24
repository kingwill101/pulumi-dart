// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_target_cloud_storage_target_filter_collection_include_regexes_pattern_cloud_storage_regex.dart';

class const PreventionDiscoveryConfigTargetCloudStorageTargetFilterCollectionIncludeRegexesPattern({
  /// Regex for Cloud Storage.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDiscoveryConfigTargetCloudStorageTargetFilterCollectionIncludeRegexesPatternCloudStorageRegex?
  >?
  cloudStorageRegex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudStorageRegex':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigTargetCloudStorageTargetFilterCollectionIncludeRegexesPatternCloudStorageRegex,
            Map<String, dynamic>
          >(cloudStorageRegex, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudStorageRegex: pulumi.decodeOptionalObjectInput(
        map['cloudStorageRegex'],
        PreventionDiscoveryConfigTargetCloudStorageTargetFilterCollectionIncludeRegexesPatternCloudStorageRegex
            .fromMap,
      ),
    );
  }
}
