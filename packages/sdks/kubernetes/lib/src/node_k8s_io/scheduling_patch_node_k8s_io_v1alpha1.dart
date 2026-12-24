// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../core/toleration_patch.dart';

/// Scheduling specifies the scheduling constraints for nodes supporting a RuntimeClass.
class const SchedulingPatchNodeK8sIoV1alpha1({
  /// nodeSelector lists labels that must be present on nodes that support this RuntimeClass. Pods using this RuntimeClass can only be scheduled to a node matched by this selector. The RuntimeClass nodeSelector is merged with a pod's existing nodeSelector. Any conflicts will cause the pod to be rejected in admission.
  final pulumi.Input<Map<String, String>?>? nodeSelector,

  /// tolerations are appended (excluding duplicates) to pods running with this RuntimeClass during admission, effectively unioning the set of nodes tolerated by the pod and the RuntimeClass.
  final pulumi.Input<List<TolerationPatch>?>? tolerations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeSelector': ?nodeSelector,
      'tolerations':
          ?pulumi.Input.mapOptionalInputValue<
            List<TolerationPatch>,
            List<Map<String, dynamic>>
          >(
            tolerations,
            (value) =>
                pulumi.Input.encodeList<TolerationPatch, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeSelector: pulumi.decodeOptionalInput(
        map['nodeSelector'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tolerations: pulumi.decodeOptionalInput(
        map['tolerations'],
        (value) => pulumi.decodeObjectList(value, TolerationPatch.fromMap),
      ),
    );
  }
}
