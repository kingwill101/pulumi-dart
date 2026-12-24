// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assigned_standard_item_response.dart';
import 'standard_assignment_metadata_response.dart';
import 'standard_assignment_properties_attestation_data_response.dart';
import 'standard_assignment_properties_exemption_data_response.dart';
import 'system_data_response.dart';

/// Result data returned by getStandardAssignment.
class const GetStandardAssignmentResult({
  /// Standard item with key as applied to this standard assignment over the given scope
  final AssignedStandardItemResponse? assignedStandard,

  /// Additional data about assignment that has Attest effect
  final StandardAssignmentPropertiesAttestationDataResponse? attestationData,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Description of the standardAssignment
  final String? description,

  /// Display name of the standardAssignment
  final String? displayName,

  /// Expected effect of this assignment (Audit/Exempt/Attest)
  final String? effect,

  /// Excluded scopes, filter out the descendants of the scope (on management scopes)
  final List<String>? excludedScopes,

  /// Additional data about assignment that has Exempt effect
  final StandardAssignmentPropertiesExemptionDataResponse? exemptionData,

  /// Expiration date of this assignment as a full ISO date
  final String? expiresOn,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The standard assignment metadata.
  final StandardAssignmentMetadataResponse? metadata,

  /// The name of the resource
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedStandard': ?assignedStandard?.toMap(),
      'attestationData': ?attestationData?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'displayName': ?displayName,
      'effect': ?effect,
      'excludedScopes': ?excludedScopes,
      'exemptionData': ?exemptionData?.toMap(),
      'expiresOn': ?expiresOn,
      'id': ?id,
      'metadata': ?metadata?.toMap(),
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedStandard: pulumi.decodeNullableObject(
        map['assignedStandard'],
        AssignedStandardItemResponse.fromMap,
      ),
      attestationData: pulumi.decodeNullableObject(
        map['attestationData'],
        StandardAssignmentPropertiesAttestationDataResponse.fromMap,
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
      excludedScopes: pulumi.decodeOptional(
        map['excludedScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exemptionData: pulumi.decodeNullableObject(
        map['exemptionData'],
        StandardAssignmentPropertiesExemptionDataResponse.fromMap,
      ),
      expiresOn: pulumi.decodeOptional(map['expiresOn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      metadata: pulumi.decodeNullableObject(
        map['metadata'],
        StandardAssignmentMetadataResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
