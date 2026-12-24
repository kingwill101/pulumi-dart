// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getManagedInstanceAdministrator.
class const GetManagedInstanceAdministratorResult({
  /// Type of the managed instance administrator.
  final String? administratorType,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource ID.
  final String? id,

  /// Login name of the managed instance administrator.
  final String? login,

  /// Resource name.
  final String? name,

  /// SID (object ID) of the managed instance administrator.
  final String? sid,

  /// Tenant ID of the managed instance administrator.
  final String? tenantId,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorType': ?administratorType,
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'login': ?login,
      'name': ?name,
      'sid': ?sid,
      'tenantId': ?tenantId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorType: pulumi.decodeOptional(
        map['administratorType'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      login: pulumi.decodeOptional(map['login'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sid: pulumi.decodeOptional(map['sid'], pulumi.decodeString),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
