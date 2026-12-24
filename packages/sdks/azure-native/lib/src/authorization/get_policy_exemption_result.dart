// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_selector_response.dart';
import 'system_data_response.dart';

/// Result data returned by getPolicyExemption.
class GetPolicyExemptionResult {
  /// The option whether validate the exemption is at or under the assignment scope.
  final String? assignmentScopeValidation;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The description of the policy exemption.
  final String? description;

  /// The display name of the policy exemption.
  final String? displayName;

  /// The policy exemption category. Possible values are Waiver and Mitigated.
  final String? exemptionCategory;

  /// The expiration date and time (in UTC ISO 8601 format yyyy-MM-ddTHH:mm:ssZ) of the policy exemption.
  final String? expiresOn;

  /// The ID of the policy exemption.
  final String? id;

  /// The policy exemption metadata. Metadata is an open ended object and is typically a collection of key value pairs.
  final dynamic metadata;

  /// The name of the policy exemption.
  final String? name;

  /// The ID of the policy assignment that is being exempted.
  final String? policyAssignmentId;

  /// The policy definition reference ID list when the associated policy assignment is an assignment of a policy set definition.
  final List<String>? policyDefinitionReferenceIds;

  /// The resource selector list to filter policies by resource properties.
  final List<ResourceSelectorResponse>? resourceSelectors;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// The type of the resource (Microsoft.Authorization/policyExemptions).
  final String? type;

  /// Creates a new [GetPolicyExemptionResult].
  /// [assignmentScopeValidation] The option whether validate the exemption is at or under the assignment scope.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [description] The description of the policy exemption.
  /// [displayName] The display name of the policy exemption.
  /// [exemptionCategory] The policy exemption category. Possible values are Waiver and Mitigated.
  /// [expiresOn] The expiration date and time (in UTC ISO 8601 format yyyy-MM-ddTHH:mm:ssZ) of the policy exemption.
  /// [id] The ID of the policy exemption.
  /// [metadata] The policy exemption metadata. Metadata is an open ended object and is typically a collection of key value pairs.
  /// [name] The name of the policy exemption.
  /// [policyAssignmentId] The ID of the policy assignment that is being exempted.
  /// [policyDefinitionReferenceIds] The policy definition reference ID list when the associated policy assignment is an assignment of a policy set definition.
  /// [resourceSelectors] The resource selector list to filter policies by resource properties.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [type] The type of the resource (Microsoft.Authorization/policyExemptions).
  new({
    String? assignmentScopeValidation,
    this.azureApiVersion,
    this.description,
    this.displayName,
    this.exemptionCategory,
    this.expiresOn,
    this.id,
    this.metadata,
    this.name,
    this.policyAssignmentId,
    this.policyDefinitionReferenceIds,
    this.resourceSelectors,
    this.systemData,
    this.type,
  }) : assignmentScopeValidation = assignmentScopeValidation ?? 'Default';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignmentScopeValidation': ?assignmentScopeValidation,
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'displayName': ?displayName,
      'exemptionCategory': ?exemptionCategory,
      'expiresOn': ?expiresOn,
      'id': ?id,
      'metadata': ?metadata,
      'name': ?name,
      'policyAssignmentId': ?policyAssignmentId,
      'policyDefinitionReferenceIds': ?policyDefinitionReferenceIds,
      'resourceSelectors': ?switch (resourceSelectors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResourceSelectorResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignmentScopeValidation: pulumi.decodeOptional(
        map['assignmentScopeValidation'],
        pulumi.decodeString,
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
      exemptionCategory: pulumi.decodeOptional(
        map['exemptionCategory'],
        pulumi.decodeString,
      ),
      expiresOn: pulumi.decodeOptional(map['expiresOn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(map['metadata'], (value) => value),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policyAssignmentId: pulumi.decodeOptional(
        map['policyAssignmentId'],
        pulumi.decodeString,
      ),
      policyDefinitionReferenceIds: pulumi.decodeOptional(
        map['policyDefinitionReferenceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceSelectors: pulumi.decodeOptional(
        map['resourceSelectors'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceSelectorResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
