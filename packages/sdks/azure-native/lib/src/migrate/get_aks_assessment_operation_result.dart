// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aksassessment_details_response.dart';
import 'aksassessment_settings_response.dart';
import 'assessment_scope_parameters_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAksAssessmentOperation.
class const GetAksAssessmentOperationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets AKS Assessment Details.
  final AKSAssessmentDetailsResponse? details,

  /// If eTag is provided in the response body, it may also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.
  final String? eTag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Gets the provisioning state.
  final String? provisioningState,

  /// Gets or sets scope parameters to identify inventory items for assessment.
  final AssessmentScopeParametersResponse? scope,

  /// Gets or sets AKS Assessment Settings.
  final AKSAssessmentSettingsResponse? settings,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'details': ?details?.toMap(),
      'eTag': ?eTag,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'scope': ?scope?.toMap(),
      'settings': ?settings?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      details: pulumi.decodeNullableObject(
        map['details'],
        AKSAssessmentDetailsResponse.fromMap,
      ),
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeNullableObject(
        map['scope'],
        AssessmentScopeParametersResponse.fromMap,
      ),
      settings: pulumi.decodeNullableObject(
        map['settings'],
        AKSAssessmentSettingsResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
