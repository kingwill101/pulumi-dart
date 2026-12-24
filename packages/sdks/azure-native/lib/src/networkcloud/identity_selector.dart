// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IdentitySelector({
  /// The type of managed identity that is being selected.
  final pulumi.Input<dynamic>? identityType,

  /// The user assigned managed identity resource ID to use. Mutually exclusive with a system assigned identity type.
  final pulumi.Input<String?>? userAssignedIdentityResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityType': ?identityType,
      'userAssignedIdentityResourceId': ?userAssignedIdentityResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityType: pulumi.decodeOptionalInput(
        map['identityType'],
        (value) => value,
      ),
      userAssignedIdentityResourceId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
