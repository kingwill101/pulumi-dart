// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capture_identity_type.dart';

/// A value that indicates whether capture description is enabled.
class const CaptureIdentity({
  /// Type of Azure Active Directory Managed Identity.
  final pulumi.Input<CaptureIdentityType?>? type,

  /// ARM ID of Managed User Identity. This property is required is the type is UserAssignedIdentity. If type is SystemAssigned, then the System Assigned Identity Associated with the namespace will be used.
  final pulumi.Input<String?>? userAssignedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': ?pulumi.Input.mapOptionalInputValue<CaptureIdentityType, String>(
        type,
        (value) => value.wireValue,
      ),
      'userAssignedIdentity': ?userAssignedIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        CaptureIdentityType.fromValue,
      ),
      userAssignedIdentity: pulumi.decodeOptionalInput(
        map['userAssignedIdentity'],
        pulumi.decodeString,
      ),
    );
  }
}
