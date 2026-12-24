// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_principals_service_principal.dart';

/// Result data returned by getServicePrincipals.
class const GetServicePrincipalsResult({
  /// The client ID of the application associated with this service principal.
  final List<String>? clientIds,

  /// A list of display names of the applications associated with the service principals.
  final List<String>? displayNames,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? ignoreMissing,

  /// The object IDs of the service principals.
  final List<String>? objectIds,
  final bool? returnAll,

  /// A list of service principals. Each `servicePrincipal` object provides the attributes documented below.
  final List<GetServicePrincipalsServicePrincipal>? servicePrincipals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientIds': ?clientIds,
      'displayNames': ?displayNames,
      'id': ?id,
      'ignoreMissing': ?ignoreMissing,
      'objectIds': ?objectIds,
      'returnAll': ?returnAll,
      'servicePrincipals': ?switch (servicePrincipals) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServicePrincipalsServicePrincipal,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientIds: pulumi.decodeOptional(
        map['clientIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayNames: pulumi.decodeOptional(
        map['displayNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ignoreMissing: pulumi.decodeOptional(
        map['ignoreMissing'],
        pulumi.decodeBool,
      ),
      objectIds: pulumi.decodeOptional(
        map['objectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      returnAll: pulumi.decodeOptional(map['returnAll'], pulumi.decodeBool),
      servicePrincipals: pulumi.decodeOptional(
        map['servicePrincipals'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServicePrincipalsServicePrincipal.fromMap,
        ),
      ),
    );
  }
}
