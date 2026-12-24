// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_target_cloud_storage_target_conditions.dart';
import 'prevention_discovery_config_target_cloud_storage_target_filter.dart';
import 'prevention_discovery_config_target_cloud_storage_target_generation_cadence.dart';

class const PreventionDiscoveryConfigTargetCloudStorageTarget({
  /// In addition to matching the filter, these conditions must be true before a profile is generated.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDiscoveryConfigTargetCloudStorageTargetConditions?
  >?
  conditions,

  /// Disable profiling for buckets that match this filter.
  final pulumi.Input<Map<String, dynamic>?>? disabled,

  /// The buckets the generationCadence applies to. The first target with a matching filter will be the one to apply to a bucket.
  /// Structure is documented below.
  required final pulumi.Input<
    PreventionDiscoveryConfigTargetCloudStorageTargetFilter
  >
  filter,

  /// How often and when to update profiles. New buckets that match both the filter and conditions are scanned as quickly as possible depending on system capacity.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDiscoveryConfigTargetCloudStorageTargetGenerationCadence?
  >?
  generationCadence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigTargetCloudStorageTargetConditions,
            Map<String, dynamic>
          >(conditions, (value) => value.toMap()),
      'disabled': ?disabled,
      'filter':
          pulumi.Input.mapInputValue<
            PreventionDiscoveryConfigTargetCloudStorageTargetFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'generationCadence':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigTargetCloudStorageTargetGenerationCadence,
            Map<String, dynamic>
          >(generationCadence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalObjectInput(
        map['conditions'],
        PreventionDiscoveryConfigTargetCloudStorageTargetConditions.fromMap,
      ),
      disabled: pulumi.decodeOptionalInput(
        map['disabled'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      filter: pulumi.decodeObjectInput(
        map['filter'],
        PreventionDiscoveryConfigTargetCloudStorageTargetFilter.fromMap,
      ),
      generationCadence: pulumi.decodeOptionalObjectInput(
        map['generationCadence'],
        PreventionDiscoveryConfigTargetCloudStorageTargetGenerationCadence
            .fromMap,
      ),
    );
  }
}
