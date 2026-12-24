// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The administration properties of the Fabric capacity resource
class const CapacityAdministrationResponse({
  /// An array of administrator user identities.
  required final pulumi.Input<List<String>> members,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'members': members};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      members: pulumi.decodeInput(
        map['members'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
