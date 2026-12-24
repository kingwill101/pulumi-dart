// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IdentityDetailsResponse({
  /// Specifies if the BI is protected by System Identity.
  final pulumi.Input<bool?>? useSystemAssignedIdentity,

  /// ARM URL for User Assigned Identity.
  final pulumi.Input<String?>? userAssignedIdentityArmUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'useSystemAssignedIdentity': ?useSystemAssignedIdentity,
      'userAssignedIdentityArmUrl': ?userAssignedIdentityArmUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      useSystemAssignedIdentity: pulumi.decodeOptionalInput(
        map['useSystemAssignedIdentity'],
        pulumi.decodeBool,
      ),
      userAssignedIdentityArmUrl: pulumi.decodeOptionalInput(
        map['userAssignedIdentityArmUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
