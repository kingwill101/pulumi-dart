// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication info when authType is systemAssignedIdentity
class const SystemAssignedIdentityAuthInfoResponse({
  /// Optional. Indicates how to configure authentication. If optInAllAuth, service linker configures authentication such as enabling identity on source resource and granting RBAC roles. If optOutAllAuth, opt out authentication setup. Default is optInAllAuth.
  final pulumi.Input<String?>? authMode,

  /// The authentication type.
  /// Expected value is 'systemAssignedIdentity'.
  required final pulumi.Input<String> authType,

  /// Indicates whether to clean up previous operation when Linker is updating or deleting
  final pulumi.Input<String?>? deleteOrUpdateBehavior,

  /// Optional, this value specifies the Azure role to be assigned
  final pulumi.Input<List<String>?>? roles,

  /// Username created in the database which is mapped to a user in AAD.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMode': ?authMode,
      'authType': authType,
      'deleteOrUpdateBehavior': ?deleteOrUpdateBehavior,
      'roles': ?roles,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMode: pulumi.decodeOptionalInput(
        map['authMode'],
        pulumi.decodeString,
      ),
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
      deleteOrUpdateBehavior: pulumi.decodeOptionalInput(
        map['deleteOrUpdateBehavior'],
        pulumi.decodeString,
      ),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
