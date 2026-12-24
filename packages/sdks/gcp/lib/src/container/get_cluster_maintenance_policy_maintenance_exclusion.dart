// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_maintenance_policy_maintenance_exclusion_exclusion_option.dart';

class const GetClusterMaintenancePolicyMaintenanceExclusion({
  required final pulumi.Input<String> endTime,
  required final pulumi.Input<String> exclusionName,

  /// Maintenance exclusion related options.
  required final pulumi.Input<
    List<GetClusterMaintenancePolicyMaintenanceExclusionExclusionOption>
  >
  exclusionOptions,
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': endTime,
      'exclusionName': exclusionName,
      'exclusionOptions':
          pulumi.Input.mapInputValue<
            List<
              GetClusterMaintenancePolicyMaintenanceExclusionExclusionOption
            >,
            List<Map<String, dynamic>>
          >(
            exclusionOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterMaintenancePolicyMaintenanceExclusionExclusionOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      exclusionName: pulumi.decodeInput(
        map['exclusionName'],
        pulumi.decodeString,
      ),
      exclusionOptions: pulumi.decodeInput(
        map['exclusionOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterMaintenancePolicyMaintenanceExclusionExclusionOption
              .fromMap,
        ),
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
