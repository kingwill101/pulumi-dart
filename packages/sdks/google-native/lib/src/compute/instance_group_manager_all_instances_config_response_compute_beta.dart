// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_properties_patch_response_compute_beta.dart';

class const InstanceGroupManagerAllInstancesConfigResponseComputeBeta({
  /// Properties to set on all instances in the group. You can add or modify properties using the instanceGroupManagers.patch or regionInstanceGroupManagers.patch. After setting allInstancesConfig on the group, you must update the group's instances to apply the configuration. To apply the configuration, set the group's updatePolicy.type field to use proactive updates or use the applyUpdatesToInstances method.
  required final pulumi.Input<InstancePropertiesPatchResponseComputeBeta>
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          pulumi.Input.mapInputValue<
            InstancePropertiesPatchResponseComputeBeta,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeObjectInput(
        map['properties'],
        InstancePropertiesPatchResponseComputeBeta.fromMap,
      ),
    );
  }
}
