// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_project_intelligence_config_filter_excluded_cloud_storage_bucket.dart';
import 'get_control_project_intelligence_config_filter_excluded_cloud_storage_location.dart';
import 'get_control_project_intelligence_config_filter_included_cloud_storage_bucket.dart';
import 'get_control_project_intelligence_config_filter_included_cloud_storage_location.dart';

class const GetControlProjectIntelligenceConfigFilter({
  /// Buckets to exclude from the Storage Intelligence plan.
  required final pulumi.Input<
    List<GetControlProjectIntelligenceConfigFilterExcludedCloudStorageBucket>
  >
  excludedCloudStorageBuckets,

  /// Locations to exclude from the Storage Intelligence plan.
  required final pulumi.Input<
    List<GetControlProjectIntelligenceConfigFilterExcludedCloudStorageLocation>
  >
  excludedCloudStorageLocations,

  /// Buckets to include in the Storage Intelligence plan.
  required final pulumi.Input<
    List<GetControlProjectIntelligenceConfigFilterIncludedCloudStorageBucket>
  >
  includedCloudStorageBuckets,

  /// Locations to include in the Storage Intelligence plan.
  required final pulumi.Input<
    List<GetControlProjectIntelligenceConfigFilterIncludedCloudStorageLocation>
  >
  includedCloudStorageLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedCloudStorageBuckets':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceConfigFilterExcludedCloudStorageBucket
            >,
            List<Map<String, dynamic>>
          >(
            excludedCloudStorageBuckets,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceConfigFilterExcludedCloudStorageBucket,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'excludedCloudStorageLocations':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceConfigFilterExcludedCloudStorageLocation
            >,
            List<Map<String, dynamic>>
          >(
            excludedCloudStorageLocations,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceConfigFilterExcludedCloudStorageLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includedCloudStorageBuckets':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceConfigFilterIncludedCloudStorageBucket
            >,
            List<Map<String, dynamic>>
          >(
            includedCloudStorageBuckets,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceConfigFilterIncludedCloudStorageBucket,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includedCloudStorageLocations':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceConfigFilterIncludedCloudStorageLocation
            >,
            List<Map<String, dynamic>>
          >(
            includedCloudStorageLocations,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceConfigFilterIncludedCloudStorageLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedCloudStorageBuckets: pulumi.decodeInput(
        map['excludedCloudStorageBuckets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceConfigFilterExcludedCloudStorageBucket
              .fromMap,
        ),
      ),
      excludedCloudStorageLocations: pulumi.decodeInput(
        map['excludedCloudStorageLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceConfigFilterExcludedCloudStorageLocation
              .fromMap,
        ),
      ),
      includedCloudStorageBuckets: pulumi.decodeInput(
        map['includedCloudStorageBuckets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceConfigFilterIncludedCloudStorageBucket
              .fromMap,
        ),
      ),
      includedCloudStorageLocations: pulumi.decodeInput(
        map['includedCloudStorageLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceConfigFilterIncludedCloudStorageLocation
              .fromMap,
        ),
      ),
    );
  }
}
