// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Connection information for HorizonDB parameter group.
class const HorizonDbClusterParameterGroupConnectionPropertiesResponse({
  /// Indicates whether the parameters should be applied immediately.
  final pulumi.Input<bool?>? applyImmediately,

  /// The resource ID of the connected parameter group.
  final pulumi.Input<String?>? id,

  /// Indication of if parameter group is applied on HorizonDB resource.
  required final pulumi.Input<String> syncStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyImmediately': ?applyImmediately,
      'id': ?id,
      'syncStatus': syncStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyImmediately: pulumi.decodeOptionalInput(
        map['applyImmediately'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      syncStatus: pulumi.decodeInput(map['syncStatus'], pulumi.decodeString),
    );
  }
}
