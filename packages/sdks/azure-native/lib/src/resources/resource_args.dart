// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'identity.dart';
import 'plan.dart';
import 'sku.dart';

/// {@template pulumi_resources_resource_args_doc}
/// The set of arguments for Resource.
/// {@endtemplate}
/// {@macro pulumi_resources_resource_args_doc}
class const ResourceArgs({
  /// The API version to use for the operation.
  required final pulumi.Input<String> apiVersion,

  /// Resource extended location.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// The identity of the resource.
  final pulumi.Input<Identity?>? identity,

  /// The kind of the resource.
  final pulumi.Input<String?>? kind,

  /// Resource location
  final pulumi.Input<String?>? location,

  /// ID of the resource that manages this resource.
  final pulumi.Input<String?>? managedBy,

  /// The parent resource identity.
  required final pulumi.Input<String> parentResourcePath,

  /// The plan of the resource.
  final pulumi.Input<Plan?>? plan,

  /// The resource properties.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group for the resource. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the resource to create.
  final pulumi.Input<String?>? resourceName,

  /// The namespace of the resource provider.
  required final pulumi.Input<String> resourceProviderNamespace,

  /// The resource type of the resource to create.
  required final pulumi.Input<String> resourceType,

  /// The SKU of the resource.
  final pulumi.Input<Sku?>? sku,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': apiVersion,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'kind': ?kind,
      'location': ?location,
      'managedBy': ?managedBy,
      'parentResourcePath': parentResourcePath,
      'plan': ?pulumi.Input.mapOptionalInputValue<Plan, Map<String, dynamic>>(
        plan,
        (value) => value.toMap(),
      ),
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'resourceName': ?resourceName,
      'resourceProviderNamespace': resourceProviderNamespace,
      'resourceType': resourceType,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeInput(map['apiVersion'], pulumi.decodeString),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedBy: pulumi.decodeOptionalInput(
        map['managedBy'],
        pulumi.decodeString,
      ),
      parentResourcePath: pulumi.decodeInput(
        map['parentResourcePath'],
        pulumi.decodeString,
      ),
      plan: pulumi.decodeOptionalObjectInput(map['plan'], Plan.fromMap),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      resourceProviderNamespace: pulumi.decodeInput(
        map['resourceProviderNamespace'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
