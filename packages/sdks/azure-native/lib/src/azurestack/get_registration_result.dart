// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRegistration.
class const GetRegistrationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Specifies the billing mode for the Azure Stack registration.
  final String? billingModel,

  /// The identifier of the registered Azure Stack.
  final String? cloudId,

  /// The entity tag used for optimistic concurrency when modifying the resource.
  final String? etag,

  /// ID of the resource.
  final String? id,

  /// Location of the resource.
  final String? location,

  /// Name of the resource.
  final String? name,

  /// The object identifier associated with the Azure Stack connecting to Azure.
  final String? objectId,

  /// Custom tags for the resource.
  final Map<String, String>? tags,

  /// Type of Resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'billingModel': ?billingModel,
      'cloudId': ?cloudId,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'objectId': ?objectId,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      billingModel: pulumi.decodeOptional(
        map['billingModel'],
        pulumi.decodeString,
      ),
      cloudId: pulumi.decodeOptional(map['cloudId'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
