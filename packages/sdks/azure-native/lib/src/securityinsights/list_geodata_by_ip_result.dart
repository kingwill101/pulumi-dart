// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listGeodataByIp.
class const ListGeodataByIpResult({
  /// The autonomous system number associated with this IP address
  final String? asn,

  /// The name of the carrier for this IP address
  final String? carrier,

  /// The city this IP address is located in
  final String? city,

  /// A numeric rating of confidence that the value in the 'city' field is correct, on a scale of 0-100
  final int? cityConfidenceFactor,

  /// The continent this IP address is located on
  final String? continent,

  /// The county this IP address is located in
  final String? country,

  /// A numeric rating of confidence that the value in the 'country' field is correct on a scale of 0-100
  final int? countryConfidenceFactor,

  /// The dotted-decimal or colon-separated string representation of the IP address
  final String? ipAddr,

  /// A description of the connection type of this IP address
  final String? ipRoutingType,

  /// The latitude of this IP address
  final String? latitude,

  /// The longitude of this IP address
  final String? longitude,

  /// The name of the organization for this IP address
  final String? organization,

  /// The type of the organization for this IP address
  final String? organizationType,

  /// The geographic region this IP address is located in
  final String? region,

  /// The state this IP address is located in
  final String? state,

  /// The abbreviated name for the state this IP address is located in
  final String? stateCode,

  /// A numeric rating of confidence that the value in the 'state' field is correct on a scale of 0-100
  final int? stateConfidenceFactor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': ?asn,
      'carrier': ?carrier,
      'city': ?city,
      'cityConfidenceFactor': ?cityConfidenceFactor,
      'continent': ?continent,
      'country': ?country,
      'countryConfidenceFactor': ?countryConfidenceFactor,
      'ipAddr': ?ipAddr,
      'ipRoutingType': ?ipRoutingType,
      'latitude': ?latitude,
      'longitude': ?longitude,
      'organization': ?organization,
      'organizationType': ?organizationType,
      'region': ?region,
      'state': ?state,
      'stateCode': ?stateCode,
      'stateConfidenceFactor': ?stateConfidenceFactor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeOptional(map['asn'], pulumi.decodeString),
      carrier: pulumi.decodeOptional(map['carrier'], pulumi.decodeString),
      city: pulumi.decodeOptional(map['city'], pulumi.decodeString),
      cityConfidenceFactor: pulumi.decodeOptional(
        map['cityConfidenceFactor'],
        pulumi.decodeInt,
      ),
      continent: pulumi.decodeOptional(map['continent'], pulumi.decodeString),
      country: pulumi.decodeOptional(map['country'], pulumi.decodeString),
      countryConfidenceFactor: pulumi.decodeOptional(
        map['countryConfidenceFactor'],
        pulumi.decodeInt,
      ),
      ipAddr: pulumi.decodeOptional(map['ipAddr'], pulumi.decodeString),
      ipRoutingType: pulumi.decodeOptional(
        map['ipRoutingType'],
        pulumi.decodeString,
      ),
      latitude: pulumi.decodeOptional(map['latitude'], pulumi.decodeString),
      longitude: pulumi.decodeOptional(map['longitude'], pulumi.decodeString),
      organization: pulumi.decodeOptional(
        map['organization'],
        pulumi.decodeString,
      ),
      organizationType: pulumi.decodeOptional(
        map['organizationType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateCode: pulumi.decodeOptional(map['stateCode'], pulumi.decodeString),
      stateConfidenceFactor: pulumi.decodeOptional(
        map['stateConfidenceFactor'],
        pulumi.decodeInt,
      ),
    );
  }
}
