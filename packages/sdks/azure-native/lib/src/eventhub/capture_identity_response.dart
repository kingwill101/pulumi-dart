// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A value that indicates whether capture description is enabled.
class const CaptureIdentityResponse({
  /// Type of Azure Active Directory Managed Identity.
  final pulumi.Input<String?>? type,

  /// ARM ID of Managed User Identity. This property is required is the type is UserAssignedIdentity. If type is SystemAssigned, then the System Assigned Identity Associated with the namespace will be used.
  final pulumi.Input<String?>? userAssignedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': ?type,
      'userAssignedIdentity': ?userAssignedIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      userAssignedIdentity: pulumi.decodeOptionalInput(
        map['userAssignedIdentity'],
        pulumi.decodeString,
      ),
    );
  }
}
