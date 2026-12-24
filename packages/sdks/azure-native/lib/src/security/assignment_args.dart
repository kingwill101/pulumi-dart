// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assigned_component_item.dart';
import 'assignment_properties_additional_data.dart';
import 'common_assigned_standard_item.dart';

/// {@template pulumi_security_assignment_args_doc}
/// The set of arguments for Assignment.
/// {@endtemplate}
/// {@macro pulumi_security_assignment_args_doc}
class const AssignmentArgs({
  /// Additional data about the assignment
  final pulumi.Input<AssignmentPropertiesAdditionalData?>? additionalData,

  /// Component item with key as applied to this standard assignment over the given scope
  final pulumi.Input<AssignedComponentItem?>? assignedComponent,

  /// Standard item with key as applied to this standard assignment over the given scope
  final pulumi.Input<CommonAssignedStandardItem?>? assignedStandard,

  /// The security assignment key - unique key for the standard assignment
  final pulumi.Input<String?>? assignmentId,

  /// description of the standardAssignment
  final pulumi.Input<String?>? description,

  /// display name of the standardAssignment
  final pulumi.Input<String?>? displayName,

  /// expected effect of this assignment (Disable/Exempt/etc)
  final pulumi.Input<String?>? effect,

  /// Expiration date of this assignment as a full ISO date
  final pulumi.Input<String?>? expiresOn,

  /// Kind of the resource
  final pulumi.Input<String?>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The assignment metadata. Metadata is an open ended object and is typically a collection of key value pairs.
  final pulumi.Input<dynamic>? metadata,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Scope to which the standardAssignment applies - can be a subscription path or a resource group under that subscription
  final pulumi.Input<String?>? scope,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalData':
          ?pulumi.Input.mapOptionalInputValue<
            AssignmentPropertiesAdditionalData,
            Map<String, dynamic>
          >(additionalData, (value) => value.toMap()),
      'assignedComponent':
          ?pulumi.Input.mapOptionalInputValue<
            AssignedComponentItem,
            Map<String, dynamic>
          >(assignedComponent, (value) => value.toMap()),
      'assignedStandard':
          ?pulumi.Input.mapOptionalInputValue<
            CommonAssignedStandardItem,
            Map<String, dynamic>
          >(assignedStandard, (value) => value.toMap()),
      'assignmentId': ?assignmentId,
      'description': ?description,
      'displayName': ?displayName,
      'effect': ?effect,
      'expiresOn': ?expiresOn,
      'kind': ?kind,
      'location': ?location,
      'metadata': ?metadata,
      'resourceGroupName': resourceGroupName,
      'scope': ?scope,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalData: pulumi.decodeOptionalObjectInput(
        map['additionalData'],
        AssignmentPropertiesAdditionalData.fromMap,
      ),
      assignedComponent: pulumi.decodeOptionalObjectInput(
        map['assignedComponent'],
        AssignedComponentItem.fromMap,
      ),
      assignedStandard: pulumi.decodeOptionalObjectInput(
        map['assignedStandard'],
        CommonAssignedStandardItem.fromMap,
      ),
      assignmentId: pulumi.decodeOptionalInput(
        map['assignmentId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      effect: pulumi.decodeOptionalInput(map['effect'], pulumi.decodeString),
      expiresOn: pulumi.decodeOptionalInput(
        map['expiresOn'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
