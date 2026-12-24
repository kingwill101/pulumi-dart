// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partial_assessment_properties_response.dart';
import 'standard_metadata_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSecurityStandard.
class const GetSecurityStandardResult({
  /// List of assessment keys to apply to standard scope.
  final List<PartialAssessmentPropertiesResponse>? assessments,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// List of all standard supported clouds.
  final List<String>? cloudProviders,

  /// Description of the standard
  final String? description,

  /// Display name of the standard, equivalent to the standardId
  final String? displayName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The security standard metadata.
  final StandardMetadataResponse? metadata,

  /// The name of the resource
  final String? name,

  /// The policy set definition id associated with the standard.
  final String? policySetDefinitionId,

  /// Standard type (Custom or Default or Compliance only currently)
  final String? standardType,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessments': ?switch (assessments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PartialAssessmentPropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'cloudProviders': ?cloudProviders,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'metadata': ?metadata?.toMap(),
      'name': ?name,
      'policySetDefinitionId': ?policySetDefinitionId,
      'standardType': ?standardType,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessments: pulumi.decodeOptional(
        map['assessments'],
        (value) => pulumi.decodeObjectList(
          value,
          PartialAssessmentPropertiesResponse.fromMap,
        ),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cloudProviders: pulumi.decodeOptional(
        map['cloudProviders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      metadata: pulumi.decodeNullableObject(
        map['metadata'],
        StandardMetadataResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policySetDefinitionId: pulumi.decodeOptional(
        map['policySetDefinitionId'],
        pulumi.decodeString,
      ),
      standardType: pulumi.decodeOptional(
        map['standardType'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
