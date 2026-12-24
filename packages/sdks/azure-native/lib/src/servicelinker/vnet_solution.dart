// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The VNet solution for linker
class const VNetSolution({
  /// Indicates whether to clean up previous operation when Linker is updating or deleting
  final pulumi.Input<dynamic>? deleteOrUpdateBehavior,

  /// Type of VNet solution.
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteOrUpdateBehavior': ?deleteOrUpdateBehavior,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteOrUpdateBehavior: pulumi.decodeOptionalInput(
        map['deleteOrUpdateBehavior'],
        (value) => value,
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
