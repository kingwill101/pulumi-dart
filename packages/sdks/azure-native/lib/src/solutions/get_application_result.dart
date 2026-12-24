// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_artifact_response.dart';
import 'application_authorization_response.dart';
import 'application_billing_details_definition_response.dart';
import 'application_client_details_response.dart';
import 'application_jit_access_policy_response.dart';
import 'application_package_contact_response.dart';
import 'application_package_support_urls_response.dart';
import 'identity_response.dart';
import 'plan_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getApplication.
class const GetApplicationResult({
  /// The fully qualified path of managed application definition Id.
  final String? applicationDefinitionId,

  /// The collection of managed application artifacts.
  final List<ApplicationArtifactResponse>? artifacts,

  /// The  read-only authorizations property that is retrieved from the application package.
  final List<ApplicationAuthorizationResponse>? authorizations,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The managed application billing details.
  final ApplicationBillingDetailsDefinitionResponse? billingDetails,

  /// The client entity that created the JIT request.
  final ApplicationClientDetailsResponse? createdBy,

  /// The read-only customer support property that is retrieved from the application package.
  final ApplicationPackageContactResponse? customerSupport,

  /// Resource ID
  final String? id,

  /// The identity of the resource.
  final IdentityResponse? identity,

  /// The managed application Jit access policy.
  final ApplicationJitAccessPolicyResponse? jitAccessPolicy,

  /// The kind of the managed application. Allowed values are MarketPlace and ServiceCatalog.
  final String? kind,

  /// Resource location
  final String? location,

  /// ID of the resource that manages this resource.
  final String? managedBy,

  /// The managed resource group Id.
  final String? managedResourceGroupId,

  /// The managed application management mode.
  final String? managementMode,

  /// Resource name
  final String? name,

  /// Name and value pairs that define the managed application outputs.
  final dynamic outputs,

  /// Name and value pairs that define the managed application parameters. It can be a JObject or a well formed JSON string.
  final dynamic parameters,

  /// The plan information.
  final PlanResponse? plan,

  /// The managed application provisioning state.
  final String? provisioningState,

  /// The publisher tenant Id.
  final String? publisherTenantId,

  /// The SKU of the resource.
  final SkuResponse? sku,

  /// The read-only support URLs property that is retrieved from the application package.
  final ApplicationPackageSupportUrlsResponse? supportUrls,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// Resource tags
  final Map<String, String>? tags,

  /// Resource type
  final String? type,

  /// The client entity that last updated the JIT request.
  final ApplicationClientDetailsResponse? updatedBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationDefinitionId': ?applicationDefinitionId,
      'artifacts': ?switch (artifacts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationArtifactResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'authorizations': ?switch (authorizations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationAuthorizationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'billingDetails': ?billingDetails?.toMap(),
      'createdBy': ?createdBy?.toMap(),
      'customerSupport': ?customerSupport?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'jitAccessPolicy': ?jitAccessPolicy?.toMap(),
      'kind': ?kind,
      'location': ?location,
      'managedBy': ?managedBy,
      'managedResourceGroupId': ?managedResourceGroupId,
      'managementMode': ?managementMode,
      'name': ?name,
      'outputs': ?outputs,
      'parameters': ?parameters,
      'plan': ?plan?.toMap(),
      'provisioningState': ?provisioningState,
      'publisherTenantId': ?publisherTenantId,
      'sku': ?sku?.toMap(),
      'supportUrls': ?supportUrls?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'updatedBy': ?updatedBy?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationDefinitionId: pulumi.decodeOptional(
        map['applicationDefinitionId'],
        pulumi.decodeString,
      ),
      artifacts: pulumi.decodeOptional(
        map['artifacts'],
        (value) =>
            pulumi.decodeObjectList(value, ApplicationArtifactResponse.fromMap),
      ),
      authorizations: pulumi.decodeOptional(
        map['authorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationAuthorizationResponse.fromMap,
        ),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      billingDetails: pulumi.decodeNullableObject(
        map['billingDetails'],
        ApplicationBillingDetailsDefinitionResponse.fromMap,
      ),
      createdBy: pulumi.decodeNullableObject(
        map['createdBy'],
        ApplicationClientDetailsResponse.fromMap,
      ),
      customerSupport: pulumi.decodeNullableObject(
        map['customerSupport'],
        ApplicationPackageContactResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      jitAccessPolicy: pulumi.decodeNullableObject(
        map['jitAccessPolicy'],
        ApplicationJitAccessPolicyResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedBy: pulumi.decodeOptional(map['managedBy'], pulumi.decodeString),
      managedResourceGroupId: pulumi.decodeOptional(
        map['managedResourceGroupId'],
        pulumi.decodeString,
      ),
      managementMode: pulumi.decodeOptional(
        map['managementMode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outputs: pulumi.decodeOptional(map['outputs'], (value) => value),
      parameters: pulumi.decodeOptional(map['parameters'], (value) => value),
      plan: pulumi.decodeNullableObject(map['plan'], PlanResponse.fromMap),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publisherTenantId: pulumi.decodeOptional(
        map['publisherTenantId'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      supportUrls: pulumi.decodeNullableObject(
        map['supportUrls'],
        ApplicationPackageSupportUrlsResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedBy: pulumi.decodeNullableObject(
        map['updatedBy'],
        ApplicationClientDetailsResponse.fromMap,
      ),
    );
  }
}
