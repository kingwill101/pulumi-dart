// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_organization_intelligence_config_filter_excluded_cloud_storage_bucket.dart';
import 'get_control_organization_intelligence_config_filter_excluded_cloud_storage_location.dart';
import 'get_control_organization_intelligence_config_filter_included_cloud_storage_bucket.dart';
import 'get_control_organization_intelligence_config_filter_included_cloud_storage_location.dart';

class const GetControlOrganizationIntelligenceConfigFilter({
  /// Buckets to exclude from the Storage Intelligence plan.
  required final pulumi.Input<
    List<
      GetControlOrganizationIntelligenceConfigFilterExcludedCloudStorageBucket
    >
  >
  excludedCloudStorageBuckets,

  /// Locations to exclude from the Storage Intelligence plan.
  required final pulumi.Input<
    List<
      GetControlOrganizationIntelligenceConfigFilterExcludedCloudStorageLocation
    >
  >
  excludedCloudStorageLocations,

  /// Buckets to include in the Storage Intelligence plan.
  required final pulumi.Input<
    List<
      GetControlOrganizationIntelligenceConfigFilterIncludedCloudStorageBucket
    >
  >
  includedCloudStorageBuckets,

  /// Locations to include in the Storage Intelligence plan.
  required final pulumi.Input<
    List<
      GetControlOrganizationIntelligenceConfigFilterIncludedCloudStorageLocation
    >
  >
  includedCloudStorageLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedCloudStorageBuckets':
          pulumi.Input.mapInputValue<
            List<
              GetControlOrganizationIntelligenceConfigFilterExcludedCloudStorageBucket
            >,
            List<Map<String, dynamic>>
          >(
            excludedCloudStorageBuckets,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlOrganizationIntelligenceConfigFilterExcludedCloudStorageBucket,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'excludedCloudStorageLocations':
          pulumi.Input.mapInputValue<
            List<
              GetControlOrganizationIntelligenceConfigFilterExcludedCloudStorageLocation
            >,
            List<Map<String, dynamic>>
          >(
            excludedCloudStorageLocations,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlOrganizationIntelligenceConfigFilterExcludedCloudStorageLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includedCloudStorageBuckets':
          pulumi.Input.mapInputValue<
            List<
              GetControlOrganizationIntelligenceConfigFilterIncludedCloudStorageBucket
            >,
            List<Map<String, dynamic>>
          >(
            includedCloudStorageBuckets,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlOrganizationIntelligenceConfigFilterIncludedCloudStorageBucket,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includedCloudStorageLocations':
          pulumi.Input.mapInputValue<
            List<
              GetControlOrganizationIntelligenceConfigFilterIncludedCloudStorageLocation
            >,
            List<Map<String, dynamic>>
          >(
            includedCloudStorageLocations,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlOrganizationIntelligenceConfigFilterIncludedCloudStorageLocation,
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
          GetControlOrganizationIntelligenceConfigFilterExcludedCloudStorageBucket
              .fromMap,
        ),
      ),
      excludedCloudStorageLocations: pulumi.decodeInput(
        map['excludedCloudStorageLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlOrganizationIntelligenceConfigFilterExcludedCloudStorageLocation
              .fromMap,
        ),
      ),
      includedCloudStorageBuckets: pulumi.decodeInput(
        map['includedCloudStorageBuckets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlOrganizationIntelligenceConfigFilterIncludedCloudStorageBucket
              .fromMap,
        ),
      ),
      includedCloudStorageLocations: pulumi.decodeInput(
        map['includedCloudStorageLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlOrganizationIntelligenceConfigFilterIncludedCloudStorageLocation
              .fromMap,
        ),
      ),
    );
  }
}
