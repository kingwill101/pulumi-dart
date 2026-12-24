// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_workload_compute_instance_restore_properties_params_resource_manager_tag.dart';

class const RestoreWorkloadComputeInstanceRestorePropertiesParams({
  /// Structure is documented below.
  final pulumi.Input<
    List<
      RestoreWorkloadComputeInstanceRestorePropertiesParamsResourceManagerTag
    >?
  >?
  resourceManagerTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceManagerTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RestoreWorkloadComputeInstanceRestorePropertiesParamsResourceManagerTag
            >,
            List<Map<String, dynamic>>
          >(
            resourceManagerTags,
            (value) =>
                pulumi.Input.encodeList<
                  RestoreWorkloadComputeInstanceRestorePropertiesParamsResourceManagerTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceManagerTags: pulumi.decodeOptionalInput(
        map['resourceManagerTags'],
        (value) => pulumi.decodeObjectList(
          value,
          RestoreWorkloadComputeInstanceRestorePropertiesParamsResourceManagerTag
              .fromMap,
        ),
      ),
    );
  }
}
