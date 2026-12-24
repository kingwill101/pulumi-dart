// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ApiRelease resources.
class const ApiReleaseState({
  /// The ID of the API Management API. Changing this forces a new API Management API Release to be created.
  final pulumi.Input<String?>? apiId,

  /// The name which should be used for this API Management API Release. Changing this forces a new API Management API Release to be created.
  final pulumi.Input<String?>? name,

  /// The Release Notes.
  final pulumi.Input<String?>? notes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiId': ?apiId, 'name': ?name, 'notes': ?notes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeOptionalInput(map['apiId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
    );
  }
}
