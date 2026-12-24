// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'eviction_target.dart';

/// EvictionSpec is a specification of an Eviction.
class const EvictionSpec({
  /// target contains a reference to an object (e.g. a pod) that should be evicted. This field is required and immutable.
  required final pulumi.Input<EvictionTarget> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'target':
          pulumi.Input.mapInputValue<EvictionTarget, Map<String, dynamic>>(
            target,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      target: pulumi.decodeObjectInput(map['target'], EvictionTarget.fromMap),
    );
  }
}
