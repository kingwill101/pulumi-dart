// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_delegated_services_delegated_service.dart';

/// Result data returned by getDelegatedServices.
class const GetDelegatedServicesResult({
  final String? accountId,

  /// Services for which the account is a delegated administrator, which have the following attributes:
  final List<GetDelegatedServicesDelegatedService>? delegatedServices,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'delegatedServices': ?switch (delegatedServices) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDelegatedServicesDelegatedService,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      delegatedServices: pulumi.decodeOptional(
        map['delegatedServices'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDelegatedServicesDelegatedService.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
    );
  }
}
