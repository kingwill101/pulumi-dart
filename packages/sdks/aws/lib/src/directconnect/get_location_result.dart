// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getLocation.
class const GetLocationResult({
  /// The available MAC Security (MACsec) port speeds for the location.
  final List<String>? availableMacsecPortSpeeds,

  /// The available port speeds for the location.
  final List<String>? availablePortSpeeds,

  /// Names of the service providers for the location.
  final List<String>? availableProviders,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? locationCode,

  /// Name of the location. This includes the name of the colocation partner and the physical site of the building.
  final String? locationName,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableMacsecPortSpeeds': ?availableMacsecPortSpeeds,
      'availablePortSpeeds': ?availablePortSpeeds,
      'availableProviders': ?availableProviders,
      'id': ?id,
      'locationCode': ?locationCode,
      'locationName': ?locationName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableMacsecPortSpeeds: pulumi.decodeOptional(
        map['availableMacsecPortSpeeds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      availablePortSpeeds: pulumi.decodeOptional(
        map['availablePortSpeeds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      availableProviders: pulumi.decodeOptional(
        map['availableProviders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      locationCode: pulumi.decodeOptional(
        map['locationCode'],
        pulumi.decodeString,
      ),
      locationName: pulumi.decodeOptional(
        map['locationName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
