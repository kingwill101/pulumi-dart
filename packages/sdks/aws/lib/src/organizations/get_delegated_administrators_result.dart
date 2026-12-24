// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_delegated_administrators_delegated_administrator.dart';

/// Result data returned by getDelegatedAdministrators.
class const GetDelegatedAdministratorsResult({
  /// List of delegated administrators in your organization, which have the following attributes:
  final List<GetDelegatedAdministratorsDelegatedAdministrator>?
  delegatedAdministrators,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? servicePrincipal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delegatedAdministrators': ?switch (delegatedAdministrators) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDelegatedAdministratorsDelegatedAdministrator,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'servicePrincipal': ?servicePrincipal,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delegatedAdministrators: pulumi.decodeOptional(
        map['delegatedAdministrators'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDelegatedAdministratorsDelegatedAdministrator.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      servicePrincipal: pulumi.decodeOptional(
        map['servicePrincipal'],
        pulumi.decodeString,
      ),
    );
  }
}
