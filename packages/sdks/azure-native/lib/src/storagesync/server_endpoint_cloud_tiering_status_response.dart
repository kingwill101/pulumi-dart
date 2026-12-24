// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_tiering_cache_performance_response.dart';
import 'cloud_tiering_date_policy_status_response.dart';
import 'cloud_tiering_files_not_tiering_response.dart';
import 'cloud_tiering_low_disk_mode_response.dart';
import 'cloud_tiering_space_savings_response.dart';
import 'cloud_tiering_volume_free_space_policy_status_response.dart';

/// Server endpoint cloud tiering status object.
class const ServerEndpointCloudTieringStatusResponse({
  /// Information regarding how well the local cache on the server is performing.
  required final pulumi.Input<CloudTieringCachePerformanceResponse>
  cachePerformance,

  /// Status of the date policy
  required final pulumi.Input<CloudTieringDatePolicyStatusResponse>
  datePolicyStatus,

  /// Information regarding files that failed to be tiered
  required final pulumi.Input<CloudTieringFilesNotTieringResponse>
  filesNotTiering,

  /// Cloud tiering health state.
  required final pulumi.Input<String> health,

  /// The last updated timestamp of health state
  required final pulumi.Input<String> healthLastUpdatedTimestamp,

  /// Last cloud tiering result (HResult)
  required final pulumi.Input<int> lastCloudTieringResult,

  /// Last cloud tiering success timestamp
  required final pulumi.Input<String> lastSuccessTimestamp,

  /// Last updated timestamp
  required final pulumi.Input<String> lastUpdatedTimestamp,

  /// Information regarding the low disk mode state
  required final pulumi.Input<CloudTieringLowDiskModeResponse> lowDiskMode,

  /// Information regarding how much local space cloud tiering is saving.
  required final pulumi.Input<CloudTieringSpaceSavingsResponse> spaceSavings,

  /// Status of the volume free space policy
  required final pulumi.Input<CloudTieringVolumeFreeSpacePolicyStatusResponse>
  volumeFreeSpacePolicyStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cachePerformance':
          pulumi.Input.mapInputValue<
            CloudTieringCachePerformanceResponse,
            Map<String, dynamic>
          >(cachePerformance, (value) => value.toMap()),
      'datePolicyStatus':
          pulumi.Input.mapInputValue<
            CloudTieringDatePolicyStatusResponse,
            Map<String, dynamic>
          >(datePolicyStatus, (value) => value.toMap()),
      'filesNotTiering':
          pulumi.Input.mapInputValue<
            CloudTieringFilesNotTieringResponse,
            Map<String, dynamic>
          >(filesNotTiering, (value) => value.toMap()),
      'health': health,
      'healthLastUpdatedTimestamp': healthLastUpdatedTimestamp,
      'lastCloudTieringResult': lastCloudTieringResult,
      'lastSuccessTimestamp': lastSuccessTimestamp,
      'lastUpdatedTimestamp': lastUpdatedTimestamp,
      'lowDiskMode':
          pulumi.Input.mapInputValue<
            CloudTieringLowDiskModeResponse,
            Map<String, dynamic>
          >(lowDiskMode, (value) => value.toMap()),
      'spaceSavings':
          pulumi.Input.mapInputValue<
            CloudTieringSpaceSavingsResponse,
            Map<String, dynamic>
          >(spaceSavings, (value) => value.toMap()),
      'volumeFreeSpacePolicyStatus':
          pulumi.Input.mapInputValue<
            CloudTieringVolumeFreeSpacePolicyStatusResponse,
            Map<String, dynamic>
          >(volumeFreeSpacePolicyStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cachePerformance: pulumi.decodeObjectInput(
        map['cachePerformance'],
        CloudTieringCachePerformanceResponse.fromMap,
      ),
      datePolicyStatus: pulumi.decodeObjectInput(
        map['datePolicyStatus'],
        CloudTieringDatePolicyStatusResponse.fromMap,
      ),
      filesNotTiering: pulumi.decodeObjectInput(
        map['filesNotTiering'],
        CloudTieringFilesNotTieringResponse.fromMap,
      ),
      health: pulumi.decodeInput(map['health'], pulumi.decodeString),
      healthLastUpdatedTimestamp: pulumi.decodeInput(
        map['healthLastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
      lastCloudTieringResult: pulumi.decodeInput(
        map['lastCloudTieringResult'],
        pulumi.decodeInt,
      ),
      lastSuccessTimestamp: pulumi.decodeInput(
        map['lastSuccessTimestamp'],
        pulumi.decodeString,
      ),
      lastUpdatedTimestamp: pulumi.decodeInput(
        map['lastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
      lowDiskMode: pulumi.decodeObjectInput(
        map['lowDiskMode'],
        CloudTieringLowDiskModeResponse.fromMap,
      ),
      spaceSavings: pulumi.decodeObjectInput(
        map['spaceSavings'],
        CloudTieringSpaceSavingsResponse.fromMap,
      ),
      volumeFreeSpacePolicyStatus: pulumi.decodeObjectInput(
        map['volumeFreeSpacePolicyStatus'],
        CloudTieringVolumeFreeSpacePolicyStatusResponse.fromMap,
      ),
    );
  }
}
