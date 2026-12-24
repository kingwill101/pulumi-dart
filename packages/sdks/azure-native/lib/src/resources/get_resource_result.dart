// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'identity_response.dart';
import 'plan_response.dart';
import 'sku_response.dart';

/// Result data returned by getResource.
class const GetResourceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Resource ID
  final String? id,

  /// The identity of the resource.
  final IdentityResponse? identity,

  /// The kind of the resource.
  final String? kind,

  /// Resource location
  final String? location,

  /// ID of the resource that manages this resource.
  final String? managedBy,

  /// Resource name
  final String? name,

  /// The plan of the resource.
  final PlanResponse? plan,

  /// The resource properties.
  final dynamic properties,

  /// The SKU of the resource.
  final SkuResponse? sku,

  /// Resource tags
  final Map<String, String>? tags,

  /// Resource type
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'kind': ?kind,
      'location': ?location,
      'managedBy': ?managedBy,
      'name': ?name,
      'plan': ?plan?.toMap(),
      'properties': ?properties,
      'sku': ?sku?.toMap(),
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
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedBy: pulumi.decodeOptional(map['managedBy'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      plan: pulumi.decodeNullableObject(map['plan'], PlanResponse.fromMap),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
