// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assignment_principal_response.dart';
import 'resource_set_description_response.dart';

/// Result data returned by getRoleAssignment.
class const GetRoleAssignmentResult({
  /// The name of the metadata object.
  final String? assignmentName,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Widget types set for the assignment.
  final ResourceSetDescriptionResponse? conflationPolicies,

  /// Connectors set for the assignment.
  final ResourceSetDescriptionResponse? connectors,

  /// Localized description for the metadata.
  final Map<String, String>? description,

  /// Localized display names for the metadata.
  final Map<String, String>? displayName,

  /// Resource ID.
  final String? id,

  /// Interactions set for the assignment.
  final ResourceSetDescriptionResponse? interactions,

  /// Kpis set for the assignment.
  final ResourceSetDescriptionResponse? kpis,

  /// Links set for the assignment.
  final ResourceSetDescriptionResponse? links,

  /// Resource name.
  final String? name,

  /// The principals being assigned to.
  final List<AssignmentPrincipalResponse>? principals,

  /// Profiles set for the assignment.
  final ResourceSetDescriptionResponse? profiles,

  /// Provisioning state.
  final String? provisioningState,

  /// The Role assignments set for the relationship links.
  final ResourceSetDescriptionResponse? relationshipLinks,

  /// The Role assignments set for the relationships.
  final ResourceSetDescriptionResponse? relationships,

  /// Type of roles.
  final String? role,

  /// The Role assignments set for the assignment.
  final ResourceSetDescriptionResponse? roleAssignments,

  /// Sas Policies set for the assignment.
  final ResourceSetDescriptionResponse? sasPolicies,

  /// The Role assignments set for the assignment.
  final ResourceSetDescriptionResponse? segments,

  /// The hub name.
  final String? tenantId,

  /// Resource type.
  final String? type,

  /// Views set for the assignment.
  final ResourceSetDescriptionResponse? views,

  /// Widget types set for the assignment.
  final ResourceSetDescriptionResponse? widgetTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignmentName': ?assignmentName,
      'azureApiVersion': ?azureApiVersion,
      'conflationPolicies': ?conflationPolicies?.toMap(),
      'connectors': ?connectors?.toMap(),
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'interactions': ?interactions?.toMap(),
      'kpis': ?kpis?.toMap(),
      'links': ?links?.toMap(),
      'name': ?name,
      'principals': ?switch (principals) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AssignmentPrincipalResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'profiles': ?profiles?.toMap(),
      'provisioningState': ?provisioningState,
      'relationshipLinks': ?relationshipLinks?.toMap(),
      'relationships': ?relationships?.toMap(),
      'role': ?role,
      'roleAssignments': ?roleAssignments?.toMap(),
      'sasPolicies': ?sasPolicies?.toMap(),
      'segments': ?segments?.toMap(),
      'tenantId': ?tenantId,
      'type': ?type,
      'views': ?views?.toMap(),
      'widgetTypes': ?widgetTypes?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignmentName: pulumi.decodeOptional(
        map['assignmentName'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      conflationPolicies: pulumi.decodeNullableObject(
        map['conflationPolicies'],
        ResourceSetDescriptionResponse.fromMap,
      ),
      connectors: pulumi.decodeNullableObject(
        map['connectors'],
        ResourceSetDescriptionResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      interactions: pulumi.decodeNullableObject(
        map['interactions'],
        ResourceSetDescriptionResponse.fromMap,
      ),
      kpis: pulumi.decodeNullableObject(
        map['kpis'],
        ResourceSetDescriptionResponse.fromMap,
      ),
      links: pulumi.decodeNullableObject(
        map['links'],
        ResourceSetDescriptionResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      principals: pulumi.decodeOptional(
        map['principals'],
        (value) =>
            pulumi.decodeObjectList(value, AssignmentPrincipalResponse.fromMap),
      ),
      profiles: pulumi.decodeNullableObject(
        map['profiles'],
        ResourceSetDescriptionResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      relationshipLinks: pulumi.decodeNullableObject(
        map['relationshipLinks'],
        ResourceSetDescriptionResponse.fromMap,
      ),
      relationships: pulumi.decodeNullableObject(
        map['relationships'],
        ResourceSetDescriptionResponse.fromMap,
      ),
      role: pulumi.decodeOptional(map['role'], pulumi.decodeString),
      roleAssignments: pulumi.decodeNullableObject(
        map['roleAssignments'],
        ResourceSetDescriptionResponse.fromMap,
      ),
      sasPolicies: pulumi.decodeNullableObject(
        map['sasPolicies'],
        ResourceSetDescriptionResponse.fromMap,
      ),
      segments: pulumi.decodeNullableObject(
        map['segments'],
        ResourceSetDescriptionResponse.fromMap,
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      views: pulumi.decodeNullableObject(
        map['views'],
        ResourceSetDescriptionResponse.fromMap,
      ),
      widgetTypes: pulumi.decodeNullableObject(
        map['widgetTypes'],
        ResourceSetDescriptionResponse.fromMap,
      ),
    );
  }
}
