// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Adds and removes POSIX capabilities from running containers.
class const CapabilitiesPatch({
  /// Added capabilities
  final pulumi.Input<List<String>?>? add,

  /// Removed capabilities
  final pulumi.Input<List<String>?>? drop,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'add': ?add, 'drop': ?drop};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      add: pulumi.decodeOptionalInput(
        map['add'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      drop: pulumi.decodeOptionalInput(
        map['drop'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
