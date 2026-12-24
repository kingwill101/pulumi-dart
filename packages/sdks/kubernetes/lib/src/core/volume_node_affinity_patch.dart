// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_selector_patch.dart';

/// VolumeNodeAffinity defines constraints that limit what nodes this volume can be accessed from.
class const VolumeNodeAffinityPatch({
  /// required specifies hard node constraints that must be met.
  final pulumi.Input<NodeSelectorPatch?>? required,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'required':
          ?pulumi.Input.mapOptionalInputValue<
            NodeSelectorPatch,
            Map<String, dynamic>
          >(required, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      required: pulumi.decodeOptionalObjectInput(
        map['required'],
        NodeSelectorPatch.fromMap,
      ),
    );
  }
}
