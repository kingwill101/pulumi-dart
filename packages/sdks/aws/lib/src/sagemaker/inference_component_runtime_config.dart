// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inference_component_runtime_config_placement_status.dart';

class const InferenceComponentRuntimeConfig({
  /// Number of runtime copies of the model container to deploy.
  required final pulumi.Input<int> copyCount,

  /// Number of copies placed on this instance type.
  final pulumi.Input<int?>? currentCopyCount,

  /// Number of runtime copies requested.
  final pulumi.Input<int?>? desiredCopyCount,

  /// Placement status of the inference component copies across instance types. See below.
  final pulumi.Input<List<InferenceComponentRuntimeConfigPlacementStatus>?>?
  placementStatuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyCount': copyCount,
      'currentCopyCount': ?currentCopyCount,
      'desiredCopyCount': ?desiredCopyCount,
      'placementStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<InferenceComponentRuntimeConfigPlacementStatus>,
            List<Map<String, dynamic>>
          >(
            placementStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  InferenceComponentRuntimeConfigPlacementStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyCount: pulumi.decodeInput(map['copyCount'], pulumi.decodeInt),
      currentCopyCount: pulumi.decodeOptionalInput(
        map['currentCopyCount'],
        pulumi.decodeInt,
      ),
      desiredCopyCount: pulumi.decodeOptionalInput(
        map['desiredCopyCount'],
        pulumi.decodeInt,
      ),
      placementStatuses: pulumi.decodeOptionalInput(
        map['placementStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          InferenceComponentRuntimeConfigPlacementStatus.fromMap,
        ),
      ),
    );
  }
}
