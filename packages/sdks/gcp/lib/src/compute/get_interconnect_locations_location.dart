// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInterconnectLocationsLocation({
  /// The postal address of the Point of Presence.
  required final pulumi.Input<String> address,

  /// The availability zone for this InterconnectLocation.
  required final pulumi.Input<String> availabilityZone,

  /// A list of features available at this InterconnectLocation.
  required final pulumi.Input<List<String>> availableFeatures,

  /// A list of link types available at this InterconnectLocation.
  required final pulumi.Input<List<String>> availableLinkTypes,

  /// The city for this location.
  required final pulumi.Input<String> city,

  /// The continent for this location.
  required final pulumi.Input<String> continent,

  /// A textual description of the resource.
  required final pulumi.Input<String> description,

  /// The name of the provider for this facility.
  required final pulumi.Input<String> facilityProvider,

  /// A provider-assigned Identifier for this facility.
  required final pulumi.Input<String> facilityProviderFacilityId,
  required final pulumi.Input<String> name,

  /// The PeeringDB facility ID for this facility.
  required final pulumi.Input<String> peeringdbFacilityId,

  /// The URI of the created resource.
  required final pulumi.Input<String> selfLink,

  /// The status of this InterconnectLocation.
  required final pulumi.Input<String> status,

  /// Reserved for future use.
  required final pulumi.Input<bool> supportsPzs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'availabilityZone': availabilityZone,
      'availableFeatures': availableFeatures,
      'availableLinkTypes': availableLinkTypes,
      'city': city,
      'continent': continent,
      'description': description,
      'facilityProvider': facilityProvider,
      'facilityProviderFacilityId': facilityProviderFacilityId,
      'name': name,
      'peeringdbFacilityId': peeringdbFacilityId,
      'selfLink': selfLink,
      'status': status,
      'supportsPzs': supportsPzs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      availabilityZone: pulumi.decodeInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availableFeatures: pulumi.decodeInput(
        map['availableFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      availableLinkTypes: pulumi.decodeInput(
        map['availableLinkTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      city: pulumi.decodeInput(map['city'], pulumi.decodeString),
      continent: pulumi.decodeInput(map['continent'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      facilityProvider: pulumi.decodeInput(
        map['facilityProvider'],
        pulumi.decodeString,
      ),
      facilityProviderFacilityId: pulumi.decodeInput(
        map['facilityProviderFacilityId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      peeringdbFacilityId: pulumi.decodeInput(
        map['peeringdbFacilityId'],
        pulumi.decodeString,
      ),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      supportsPzs: pulumi.decodeInput(map['supportsPzs'], pulumi.decodeBool),
    );
  }
}
