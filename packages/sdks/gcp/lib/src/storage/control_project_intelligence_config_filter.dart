// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'control_project_intelligence_config_filter_excluded_cloud_storage_buckets.dart';
import 'control_project_intelligence_config_filter_excluded_cloud_storage_locations.dart';
import 'control_project_intelligence_config_filter_included_cloud_storage_buckets.dart';
import 'control_project_intelligence_config_filter_included_cloud_storage_locations.dart';

class const ControlProjectIntelligenceConfigFilter({
  /// Buckets to exclude from the Storage Intelligence plan.
  /// Structure is documented below.
  final pulumi.Input<
    ControlProjectIntelligenceConfigFilterExcludedCloudStorageBuckets?
  >?
  excludedCloudStorageBuckets,

  /// Locations to exclude from the Storage Intelligence plan.
  /// Structure is documented below.
  final pulumi.Input<
    ControlProjectIntelligenceConfigFilterExcludedCloudStorageLocations?
  >?
  excludedCloudStorageLocations,

  /// Buckets to include in the Storage Intelligence plan.
  /// Structure is documented below.
  final pulumi.Input<
    ControlProjectIntelligenceConfigFilterIncludedCloudStorageBuckets?
  >?
  includedCloudStorageBuckets,

  /// Locations to include in the Storage Intelligence plan.
  /// Structure is documented below.
  final pulumi.Input<
    ControlProjectIntelligenceConfigFilterIncludedCloudStorageLocations?
  >?
  includedCloudStorageLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedCloudStorageBuckets':
          ?pulumi.Input.mapOptionalInputValue<
            ControlProjectIntelligenceConfigFilterExcludedCloudStorageBuckets,
            Map<String, dynamic>
          >(excludedCloudStorageBuckets, (value) => value.toMap()),
      'excludedCloudStorageLocations':
          ?pulumi.Input.mapOptionalInputValue<
            ControlProjectIntelligenceConfigFilterExcludedCloudStorageLocations,
            Map<String, dynamic>
          >(excludedCloudStorageLocations, (value) => value.toMap()),
      'includedCloudStorageBuckets':
          ?pulumi.Input.mapOptionalInputValue<
            ControlProjectIntelligenceConfigFilterIncludedCloudStorageBuckets,
            Map<String, dynamic>
          >(includedCloudStorageBuckets, (value) => value.toMap()),
      'includedCloudStorageLocations':
          ?pulumi.Input.mapOptionalInputValue<
            ControlProjectIntelligenceConfigFilterIncludedCloudStorageLocations,
            Map<String, dynamic>
          >(includedCloudStorageLocations, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedCloudStorageBuckets: pulumi.decodeOptionalObjectInput(
        map['excludedCloudStorageBuckets'],
        ControlProjectIntelligenceConfigFilterExcludedCloudStorageBuckets
            .fromMap,
      ),
      excludedCloudStorageLocations: pulumi.decodeOptionalObjectInput(
        map['excludedCloudStorageLocations'],
        ControlProjectIntelligenceConfigFilterExcludedCloudStorageLocations
            .fromMap,
      ),
      includedCloudStorageBuckets: pulumi.decodeOptionalObjectInput(
        map['includedCloudStorageBuckets'],
        ControlProjectIntelligenceConfigFilterIncludedCloudStorageBuckets
            .fromMap,
      ),
      includedCloudStorageLocations: pulumi.decodeOptionalObjectInput(
        map['includedCloudStorageLocations'],
        ControlProjectIntelligenceConfigFilterIncludedCloudStorageLocations
            .fromMap,
      ),
    );
  }
}
