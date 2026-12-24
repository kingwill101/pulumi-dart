// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getInterconnectLocation.
class const GetInterconnectLocationResult({
  /// The postal address of the Point of Presence.
  final String? address,

  /// The availability zone for this InterconnectLocation.
  final String? availabilityZone,

  /// The city for this location.
  final String? city,

  /// The continent for this location.
  final String? continent,

  /// A textual description of the resource.
  final String? description,

  /// The name of the provider for this facility.
  final String? facilityProvider,

  /// A provider-assigned Identifier for this facility.
  final String? facilityProviderFacilityId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// The PeeringDB facility ID for this facility.
  final String? peeringdbFacilityId,
  final String? project,

  /// The URI of the created resource.
  final String? selfLink,

  /// The status of this InterconnectLocation.
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'availabilityZone': ?availabilityZone,
      'city': ?city,
      'continent': ?continent,
      'description': ?description,
      'facilityProvider': ?facilityProvider,
      'facilityProviderFacilityId': ?facilityProviderFacilityId,
      'id': ?id,
      'name': ?name,
      'peeringdbFacilityId': ?peeringdbFacilityId,
      'project': ?project,
      'selfLink': ?selfLink,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptional(map['address'], pulumi.decodeString),
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      city: pulumi.decodeOptional(map['city'], pulumi.decodeString),
      continent: pulumi.decodeOptional(map['continent'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      facilityProvider: pulumi.decodeOptional(
        map['facilityProvider'],
        pulumi.decodeString,
      ),
      facilityProviderFacilityId: pulumi.decodeOptional(
        map['facilityProviderFacilityId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peeringdbFacilityId: pulumi.decodeOptional(
        map['peeringdbFacilityId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
