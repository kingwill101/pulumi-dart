// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Connection information for HorizonDB parameter group.
class const HorizonDbClusterParameterGroupConnectionProperties({
  /// Indicates whether the parameters should be applied immediately.
  final pulumi.Input<bool?>? applyImmediately,

  /// The resource ID of the connected parameter group.
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'applyImmediately': ?applyImmediately, 'id': ?id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyImmediately: pulumi.decodeOptionalInput(
        map['applyImmediately'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
    );
  }
}
