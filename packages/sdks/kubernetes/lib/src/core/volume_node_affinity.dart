// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_selector.dart';

/// VolumeNodeAffinity defines constraints that limit what nodes this volume can be accessed from.
class const VolumeNodeAffinity({
  /// required specifies hard node constraints that must be met.
  final pulumi.Input<NodeSelector?>? required,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'required':
          ?pulumi.Input.mapOptionalInputValue<
            NodeSelector,
            Map<String, dynamic>
          >(required, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      required: pulumi.decodeOptionalObjectInput(
        map['required'],
        NodeSelector.fromMap,
      ),
    );
  }
}
