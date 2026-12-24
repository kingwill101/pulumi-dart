// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FlexibleServerActiveDirectoryAdministratory resources.
class const FlexibleServerActiveDirectoryAdministratoryState({
  /// The resource ID of the identity used for AAD Authentication.
  final pulumi.Input<String?>? identityId,

  /// The login name of the principal to set as the server administrator
  final pulumi.Input<String?>? login,

  /// The ID of the principal to set as the server administrator. For a managed identity this should be the Client ID of the identity.
  final pulumi.Input<String?>? objectId,

  /// The resource ID of the MySQL Flexible Server. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? serverId,

  /// The Azure Tenant ID.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityId': ?identityId,
      'login': ?login,
      'objectId': ?objectId,
      'serverId': ?serverId,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityId: pulumi.decodeOptionalInput(
        map['identityId'],
        pulumi.decodeString,
      ),
      login: pulumi.decodeOptionalInput(map['login'], pulumi.decodeString),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      serverId: pulumi.decodeOptionalInput(
        map['serverId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
