// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'control_organization_intelligence_config_filter_excluded_cloud_storage_buckets.dart';
import 'control_organization_intelligence_config_filter_excluded_cloud_storage_locations.dart';
import 'control_organization_intelligence_config_filter_included_cloud_storage_buckets.dart';
import 'control_organization_intelligence_config_filter_included_cloud_storage_locations.dart';

class const ControlOrganizationIntelligenceConfigFilter({
  /// Buckets to exclude from the Storage Intelligence plan.
  /// Structure is documented below.
  final pulumi.Input<
    ControlOrganizationIntelligenceConfigFilterExcludedCloudStorageBuckets?
  >?
  excludedCloudStorageBuckets,

  /// Locations to exclude from the Storage Intelligence plan.
  /// Structure is documented below.
  final pulumi.Input<
    ControlOrganizationIntelligenceConfigFilterExcludedCloudStorageLocations?
  >?
  excludedCloudStorageLocations,

  /// Buckets to include in the Storage Intelligence plan.
  /// Structure is documented below.
  final pulumi.Input<
    ControlOrganizationIntelligenceConfigFilterIncludedCloudStorageBuckets?
  >?
  includedCloudStorageBuckets,

  /// Locations to include in the Storage Intelligence plan.
  /// Structure is documented below.
  final pulumi.Input<
    ControlOrganizationIntelligenceConfigFilterIncludedCloudStorageLocations?
  >?
  includedCloudStorageLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedCloudStorageBuckets':
          ?pulumi.Input.mapOptionalInputValue<
            ControlOrganizationIntelligenceConfigFilterExcludedCloudStorageBuckets,
            Map<String, dynamic>
          >(excludedCloudStorageBuckets, (value) => value.toMap()),
      'excludedCloudStorageLocations':
          ?pulumi.Input.mapOptionalInputValue<
            ControlOrganizationIntelligenceConfigFilterExcludedCloudStorageLocations,
            Map<String, dynamic>
          >(excludedCloudStorageLocations, (value) => value.toMap()),
      'includedCloudStorageBuckets':
          ?pulumi.Input.mapOptionalInputValue<
            ControlOrganizationIntelligenceConfigFilterIncludedCloudStorageBuckets,
            Map<String, dynamic>
          >(includedCloudStorageBuckets, (value) => value.toMap()),
      'includedCloudStorageLocations':
          ?pulumi.Input.mapOptionalInputValue<
            ControlOrganizationIntelligenceConfigFilterIncludedCloudStorageLocations,
            Map<String, dynamic>
          >(includedCloudStorageLocations, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedCloudStorageBuckets: pulumi.decodeOptionalObjectInput(
        map['excludedCloudStorageBuckets'],
        ControlOrganizationIntelligenceConfigFilterExcludedCloudStorageBuckets
            .fromMap,
      ),
      excludedCloudStorageLocations: pulumi.decodeOptionalObjectInput(
        map['excludedCloudStorageLocations'],
        ControlOrganizationIntelligenceConfigFilterExcludedCloudStorageLocations
            .fromMap,
      ),
      includedCloudStorageBuckets: pulumi.decodeOptionalObjectInput(
        map['includedCloudStorageBuckets'],
        ControlOrganizationIntelligenceConfigFilterIncludedCloudStorageBuckets
            .fromMap,
      ),
      includedCloudStorageLocations: pulumi.decodeOptionalObjectInput(
        map['includedCloudStorageLocations'],
        ControlOrganizationIntelligenceConfigFilterIncludedCloudStorageLocations
            .fromMap,
      ),
    );
  }
}
