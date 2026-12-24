// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capability.dart';
import 'hierarchy.dart';

/// Context Properties
class const ContextProperties({
  /// List of Capabilities
  required final pulumi.Input<List<Capability>> capabilities,

  /// List of Hierarchies
  required final pulumi.Input<List<Hierarchy>> hierarchies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities':
          pulumi.Input.mapInputValue<
            List<Capability>,
            List<Map<String, dynamic>>
          >(
            capabilities,
            (value) =>
                pulumi.Input.encodeList<Capability, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'hierarchies':
          pulumi
              .Input.mapInputValue<List<Hierarchy>, List<Map<String, dynamic>>>(
            hierarchies,
            (value) => pulumi.Input.encodeList<Hierarchy, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeInput(
        map['capabilities'],
        (value) => pulumi.decodeObjectList(value, Capability.fromMap),
      ),
      hierarchies: pulumi.decodeInput(
        map['hierarchies'],
        (value) => pulumi.decodeObjectList(value, Hierarchy.fromMap),
      ),
    );
  }
}
