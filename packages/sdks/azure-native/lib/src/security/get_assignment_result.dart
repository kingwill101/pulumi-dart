// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assigned_component_item_response.dart';
import 'assigned_standard_item_response.dart';
import 'assignment_properties_additional_data_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAssignment.
class const GetAssignmentResult({
  /// Additional data about the assignment
  final AssignmentPropertiesAdditionalDataResponse? additionalData,

  /// Component item with key as applied to this standard assignment over the given scope
  final AssignedComponentItemResponse? assignedComponent,

  /// Standard item with key as applied to this standard assignment over the given scope
  final AssignedStandardItemResponse? assignedStandard,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// description of the standardAssignment
  final String? description,

  /// display name of the standardAssignment
  final String? displayName,

  /// expected effect of this assignment (Disable/Exempt/etc)
  final String? effect,

  /// Entity tag is used for comparing two or more entities from the same requested resource.
  final String? etag,

  /// Expiration date of this assignment as a full ISO date
  final String? expiresOn,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Kind of the resource
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// The assignment metadata. Metadata is an open ended object and is typically a collection of key value pairs.
  final dynamic metadata,

  /// The name of the resource
  final String? name,

  /// Scope to which the standardAssignment applies - can be a subscription path or a resource group under that subscription
  final String? scope,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalData': ?additionalData?.toMap(),
      'assignedComponent': ?assignedComponent?.toMap(),
      'assignedStandard': ?assignedStandard?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'displayName': ?displayName,
      'effect': ?effect,
      'etag': ?etag,
      'expiresOn': ?expiresOn,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'metadata': ?metadata,
      'name': ?name,
      'scope': ?scope,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalData: pulumi.decodeNullableObject(
        map['additionalData'],
        AssignmentPropertiesAdditionalDataResponse.fromMap,
      ),
      assignedComponent: pulumi.decodeNullableObject(
        map['assignedComponent'],
        AssignedComponentItemResponse.fromMap,
      ),
      assignedStandard: pulumi.decodeNullableObject(
        map['assignedStandard'],
        AssignedStandardItemResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      effect: pulumi.decodeOptional(map['effect'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      expiresOn: pulumi.decodeOptional(map['expiresOn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(map['metadata'], (value) => value),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
