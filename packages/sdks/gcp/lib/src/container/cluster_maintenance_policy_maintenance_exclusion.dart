// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_maintenance_policy_maintenance_exclusion_exclusion_options.dart';

class const ClusterMaintenancePolicyMaintenanceExclusion({
  /// The end time of the exclusion window, in RFC3339 format. Exactly one of `endTime` and `exclusion_options.end_time_behavior` should be specified.
  final pulumi.Input<String?>? endTime,

  /// The name of the maintenance exclusion.
  required final pulumi.Input<String> exclusionName,

  /// MaintenanceExclusionOptions provides maintenance exclusion related options. Structure is documented below.
  final pulumi.Input<
    ClusterMaintenancePolicyMaintenanceExclusionExclusionOptions?
  >?
  exclusionOptions,

  /// The start time of the exclusion window, in RFC3339 format.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'exclusionName': exclusionName,
      'exclusionOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterMaintenancePolicyMaintenanceExclusionExclusionOptions,
            Map<String, dynamic>
          >(exclusionOptions, (value) => value.toMap()),
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      exclusionName: pulumi.decodeInput(
        map['exclusionName'],
        pulumi.decodeString,
      ),
      exclusionOptions: pulumi.decodeOptionalObjectInput(
        map['exclusionOptions'],
        ClusterMaintenancePolicyMaintenanceExclusionExclusionOptions.fromMap,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
