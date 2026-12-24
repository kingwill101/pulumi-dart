// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_folder_intelligence_config_filter_excluded_cloud_storage_bucket.dart';
import 'get_control_folder_intelligence_config_filter_excluded_cloud_storage_location.dart';
import 'get_control_folder_intelligence_config_filter_included_cloud_storage_bucket.dart';
import 'get_control_folder_intelligence_config_filter_included_cloud_storage_location.dart';

class const GetControlFolderIntelligenceConfigFilter({
  /// Buckets to exclude from the Storage Intelligence plan.
  required final pulumi.Input<
    List<GetControlFolderIntelligenceConfigFilterExcludedCloudStorageBucket>
  >
  excludedCloudStorageBuckets,

  /// Locations to exclude from the Storage Intelligence plan.
  required final pulumi.Input<
    List<GetControlFolderIntelligenceConfigFilterExcludedCloudStorageLocation>
  >
  excludedCloudStorageLocations,

  /// Buckets to include in the Storage Intelligence plan.
  required final pulumi.Input<
    List<GetControlFolderIntelligenceConfigFilterIncludedCloudStorageBucket>
  >
  includedCloudStorageBuckets,

  /// Locations to include in the Storage Intelligence plan.
  required final pulumi.Input<
    List<GetControlFolderIntelligenceConfigFilterIncludedCloudStorageLocation>
  >
  includedCloudStorageLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedCloudStorageBuckets':
          pulumi.Input.mapInputValue<
            List<
              GetControlFolderIntelligenceConfigFilterExcludedCloudStorageBucket
            >,
            List<Map<String, dynamic>>
          >(
            excludedCloudStorageBuckets,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlFolderIntelligenceConfigFilterExcludedCloudStorageBucket,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'excludedCloudStorageLocations':
          pulumi.Input.mapInputValue<
            List<
              GetControlFolderIntelligenceConfigFilterExcludedCloudStorageLocation
            >,
            List<Map<String, dynamic>>
          >(
            excludedCloudStorageLocations,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlFolderIntelligenceConfigFilterExcludedCloudStorageLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includedCloudStorageBuckets':
          pulumi.Input.mapInputValue<
            List<
              GetControlFolderIntelligenceConfigFilterIncludedCloudStorageBucket
            >,
            List<Map<String, dynamic>>
          >(
            includedCloudStorageBuckets,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlFolderIntelligenceConfigFilterIncludedCloudStorageBucket,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includedCloudStorageLocations':
          pulumi.Input.mapInputValue<
            List<
              GetControlFolderIntelligenceConfigFilterIncludedCloudStorageLocation
            >,
            List<Map<String, dynamic>>
          >(
            includedCloudStorageLocations,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlFolderIntelligenceConfigFilterIncludedCloudStorageLocation,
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
          GetControlFolderIntelligenceConfigFilterExcludedCloudStorageBucket
              .fromMap,
        ),
      ),
      excludedCloudStorageLocations: pulumi.decodeInput(
        map['excludedCloudStorageLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlFolderIntelligenceConfigFilterExcludedCloudStorageLocation
              .fromMap,
        ),
      ),
      includedCloudStorageBuckets: pulumi.decodeInput(
        map['includedCloudStorageBuckets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlFolderIntelligenceConfigFilterIncludedCloudStorageBucket
              .fromMap,
        ),
      ),
      includedCloudStorageLocations: pulumi.decodeInput(
        map['includedCloudStorageLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlFolderIntelligenceConfigFilterIncludedCloudStorageLocation
              .fromMap,
        ),
      ),
    );
  }
}
