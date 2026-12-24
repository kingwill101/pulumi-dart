// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity_type.dart';

class const DefaultIdentity({
  /// Type of managed service identity.
  final pulumi.Input<ManagedServiceIdentityType?>? identityType,
  final pulumi.Input<String?>? userAssignedIdentityResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityType':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentityType,
            String
          >(identityType, (value) => value.wireValue),
      'userAssignedIdentityResourceId': ?userAssignedIdentityResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityType: pulumi.decodeEnumOptionalInput(
        map['identityType'],
        ManagedServiceIdentityType.fromValue,
      ),
      userAssignedIdentityResourceId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
