// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'eviction_target_patch.dart';

/// EvictionSpec is a specification of an Eviction.
class const EvictionSpecPatch({
  /// target contains a reference to an object (e.g. a pod) that should be evicted. This field is required and immutable.
  final pulumi.Input<EvictionTargetPatch?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            EvictionTargetPatch,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        EvictionTargetPatch.fromMap,
      ),
    );
  }
}
