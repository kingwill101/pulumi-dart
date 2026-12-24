// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getService.
class const GetServiceResult({
  /// Windows IoT Device Service OEM AAD domain
  final String? adminDomainName,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Windows IoT Device Service ODM AAD domain
  final String? billingDomainName,

  /// The Etag field is *not* required. If it is provided in the response body, it must also be provided as a header per the normal ETag convention.
  final String? etag,

  /// Fully qualified resource Id for the resource
  final String? id,

  /// The Azure Region where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Windows IoT Device Service notes.
  final String? notes,

  /// Windows IoT Device Service device allocation,
  final double? quantity,

  /// Windows IoT Device Service start date,
  final String? startDate,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminDomainName': ?adminDomainName,
      'azureApiVersion': ?azureApiVersion,
      'billingDomainName': ?billingDomainName,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'notes': ?notes,
      'quantity': ?quantity,
      'startDate': ?startDate,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminDomainName: pulumi.decodeOptional(
        map['adminDomainName'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      billingDomainName: pulumi.decodeOptional(
        map['billingDomainName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notes: pulumi.decodeOptional(map['notes'], pulumi.decodeString),
      quantity: pulumi.decodeOptional(map['quantity'], pulumi.decodeNumber),
      startDate: pulumi.decodeOptional(map['startDate'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
