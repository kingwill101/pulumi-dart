// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assignment_principal.dart';
import 'resource_set_description.dart';
import 'role_types.dart';

/// {@template pulumi_customerinsights_role_assignment_args_doc}
/// The set of arguments for RoleAssignment.
/// {@endtemplate}
/// {@macro pulumi_customerinsights_role_assignment_args_doc}
class const RoleAssignmentArgs({
  /// The assignment name
  final pulumi.Input<String?>? assignmentName,

  /// Widget types set for the assignment.
  final pulumi.Input<ResourceSetDescription?>? conflationPolicies,

  /// Connectors set for the assignment.
  final pulumi.Input<ResourceSetDescription?>? connectors,

  /// Localized description for the metadata.
  final pulumi.Input<Map<String, String>?>? description,

  /// Localized display names for the metadata.
  final pulumi.Input<Map<String, String>?>? displayName,

  /// The name of the hub.
  required final pulumi.Input<String> hubName,

  /// Interactions set for the assignment.
  final pulumi.Input<ResourceSetDescription?>? interactions,

  /// Kpis set for the assignment.
  final pulumi.Input<ResourceSetDescription?>? kpis,

  /// Links set for the assignment.
  final pulumi.Input<ResourceSetDescription?>? links,

  /// The principals being assigned to.
  required final pulumi.Input<List<AssignmentPrincipal>> principals,

  /// Profiles set for the assignment.
  final pulumi.Input<ResourceSetDescription?>? profiles,

  /// The Role assignments set for the relationship links.
  final pulumi.Input<ResourceSetDescription?>? relationshipLinks,

  /// The Role assignments set for the relationships.
  final pulumi.Input<ResourceSetDescription?>? relationships,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Type of roles.
  required final pulumi.Input<RoleTypes> role,

  /// The Role assignments set for the assignment.
  final pulumi.Input<ResourceSetDescription?>? roleAssignments,

  /// Sas Policies set for the assignment.
  final pulumi.Input<ResourceSetDescription?>? sasPolicies,

  /// The Role assignments set for the assignment.
  final pulumi.Input<ResourceSetDescription?>? segments,

  /// Views set for the assignment.
  final pulumi.Input<ResourceSetDescription?>? views,

  /// Widget types set for the assignment.
  final pulumi.Input<ResourceSetDescription?>? widgetTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignmentName': ?assignmentName,
      'conflationPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSetDescription,
            Map<String, dynamic>
          >(conflationPolicies, (value) => value.toMap()),
      'connectors':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSetDescription,
            Map<String, dynamic>
          >(connectors, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'hubName': hubName,
      'interactions':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSetDescription,
            Map<String, dynamic>
          >(interactions, (value) => value.toMap()),
      'kpis':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSetDescription,
            Map<String, dynamic>
          >(kpis, (value) => value.toMap()),
      'links':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSetDescription,
            Map<String, dynamic>
          >(links, (value) => value.toMap()),
      'principals':
          pulumi.Input.mapInputValue<
            List<AssignmentPrincipal>,
            List<Map<String, dynamic>>
          >(
            principals,
            (value) =>
                pulumi.Input.encodeList<
                  AssignmentPrincipal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'profiles':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSetDescription,
            Map<String, dynamic>
          >(profiles, (value) => value.toMap()),
      'relationshipLinks':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSetDescription,
            Map<String, dynamic>
          >(relationshipLinks, (value) => value.toMap()),
      'relationships':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSetDescription,
            Map<String, dynamic>
          >(relationships, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'role': pulumi.Input.mapInputValue<RoleTypes, String>(
        role,
        (value) => value.wireValue,
      ),
      'roleAssignments':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSetDescription,
            Map<String, dynamic>
          >(roleAssignments, (value) => value.toMap()),
      'sasPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSetDescription,
            Map<String, dynamic>
          >(sasPolicies, (value) => value.toMap()),
      'segments':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSetDescription,
            Map<String, dynamic>
          >(segments, (value) => value.toMap()),
      'views':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSetDescription,
            Map<String, dynamic>
          >(views, (value) => value.toMap()),
      'widgetTypes':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceSetDescription,
            Map<String, dynamic>
          >(widgetTypes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignmentName: pulumi.decodeOptionalInput(
        map['assignmentName'],
        pulumi.decodeString,
      ),
      conflationPolicies: pulumi.decodeOptionalObjectInput(
        map['conflationPolicies'],
        ResourceSetDescription.fromMap,
      ),
      connectors: pulumi.decodeOptionalObjectInput(
        map['connectors'],
        ResourceSetDescription.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
      interactions: pulumi.decodeOptionalObjectInput(
        map['interactions'],
        ResourceSetDescription.fromMap,
      ),
      kpis: pulumi.decodeOptionalObjectInput(
        map['kpis'],
        ResourceSetDescription.fromMap,
      ),
      links: pulumi.decodeOptionalObjectInput(
        map['links'],
        ResourceSetDescription.fromMap,
      ),
      principals: pulumi.decodeInput(
        map['principals'],
        (value) => pulumi.decodeObjectList(value, AssignmentPrincipal.fromMap),
      ),
      profiles: pulumi.decodeOptionalObjectInput(
        map['profiles'],
        ResourceSetDescription.fromMap,
      ),
      relationshipLinks: pulumi.decodeOptionalObjectInput(
        map['relationshipLinks'],
        ResourceSetDescription.fromMap,
      ),
      relationships: pulumi.decodeOptionalObjectInput(
        map['relationships'],
        ResourceSetDescription.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeEnumInput(map['role'], RoleTypes.fromValue),
      roleAssignments: pulumi.decodeOptionalObjectInput(
        map['roleAssignments'],
        ResourceSetDescription.fromMap,
      ),
      sasPolicies: pulumi.decodeOptionalObjectInput(
        map['sasPolicies'],
        ResourceSetDescription.fromMap,
      ),
      segments: pulumi.decodeOptionalObjectInput(
        map['segments'],
        ResourceSetDescription.fromMap,
      ),
      views: pulumi.decodeOptionalObjectInput(
        map['views'],
        ResourceSetDescription.fromMap,
      ),
      widgetTypes: pulumi.decodeOptionalObjectInput(
        map['widgetTypes'],
        ResourceSetDescription.fromMap,
      ),
    );
  }
}
