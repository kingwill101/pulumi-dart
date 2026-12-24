// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The definition of a linked resource.
class const LinkedResourceResponse({
  /// The ARM id of the linked resource.
  final pulumi.Input<String?>? id,

  /// The location of the linked resource.
  final pulumi.Input<String?>? location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'location': ?location};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
    );
  }
}
