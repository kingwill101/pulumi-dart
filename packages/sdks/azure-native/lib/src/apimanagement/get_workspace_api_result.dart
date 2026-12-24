// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_contact_information_response.dart';
import 'api_license_information_response.dart';
import 'api_version_set_contract_details_response.dart';
import 'authentication_settings_contract_response.dart';
import 'subscription_key_parameter_names_contract_response.dart';

/// Result data returned by getWorkspaceApi.
class const GetWorkspaceApiResult({
  /// Describes the revision of the API. If no value is provided, default revision 1 is created
  final String? apiRevision,

  /// Description of the API Revision.
  final String? apiRevisionDescription,

  /// Type of API.
  final String? apiType,

  /// Indicates the version identifier of the API if the API is versioned
  final String? apiVersion,

  /// Description of the API Version.
  final String? apiVersionDescription,

  /// Version set details
  final ApiVersionSetContractDetailsResponse? apiVersionSet,

  /// A resource identifier for the related ApiVersionSet.
  final String? apiVersionSetId,

  /// Collection of authentication settings included into this API.
  final AuthenticationSettingsContractResponse? authenticationSettings,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Contact information for the API.
  final ApiContactInformationResponse? contact,

  /// Description of the API. May include HTML formatting tags.
  final String? description,

  /// API name. Must be 1 to 300 characters long.
  final String? displayName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Indicates if API revision is current api revision.
  final bool? isCurrent,

  /// Indicates if API revision is accessible via the gateway.
  final bool? isOnline,

  /// License information for the API.
  final ApiLicenseInformationResponse? license,

  /// The name of the resource
  final String? name,

  /// Relative URL uniquely identifying this API and all of its resource paths within the API Management service instance. It is appended to the API endpoint base URL specified during the service instance creation to form a public URL for this API.
  final String? path,

  /// Describes on which protocols the operations in this API can be invoked.
  final List<String>? protocols,

  /// The provisioning state
  final String? provisioningState,

  /// Absolute URL of the backend service implementing this API. Cannot be more than 2000 characters long.
  final String? serviceUrl,

  /// API identifier of the source API.
  final String? sourceApiId,

  /// Protocols over which API is made available.
  final SubscriptionKeyParameterNamesContractResponse?
  subscriptionKeyParameterNames,

  /// Specifies whether an API or Product subscription is required for accessing the API.
  final bool? subscriptionRequired,

  /// A URL to the Terms of Service for the API. MUST be in the format of a URL.
  final String? termsOfServiceUrl,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiRevision': ?apiRevision,
      'apiRevisionDescription': ?apiRevisionDescription,
      'apiType': ?apiType,
      'apiVersion': ?apiVersion,
      'apiVersionDescription': ?apiVersionDescription,
      'apiVersionSet': ?apiVersionSet?.toMap(),
      'apiVersionSetId': ?apiVersionSetId,
      'authenticationSettings': ?authenticationSettings?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'contact': ?contact?.toMap(),
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'isCurrent': ?isCurrent,
      'isOnline': ?isOnline,
      'license': ?license?.toMap(),
      'name': ?name,
      'path': ?path,
      'protocols': ?protocols,
      'provisioningState': ?provisioningState,
      'serviceUrl': ?serviceUrl,
      'sourceApiId': ?sourceApiId,
      'subscriptionKeyParameterNames': ?subscriptionKeyParameterNames?.toMap(),
      'subscriptionRequired': ?subscriptionRequired,
      'termsOfServiceUrl': ?termsOfServiceUrl,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiRevision: pulumi.decodeOptional(
        map['apiRevision'],
        pulumi.decodeString,
      ),
      apiRevisionDescription: pulumi.decodeOptional(
        map['apiRevisionDescription'],
        pulumi.decodeString,
      ),
      apiType: pulumi.decodeOptional(map['apiType'], pulumi.decodeString),
      apiVersion: pulumi.decodeOptional(map['apiVersion'], pulumi.decodeString),
      apiVersionDescription: pulumi.decodeOptional(
        map['apiVersionDescription'],
        pulumi.decodeString,
      ),
      apiVersionSet: pulumi.decodeNullableObject(
        map['apiVersionSet'],
        ApiVersionSetContractDetailsResponse.fromMap,
      ),
      apiVersionSetId: pulumi.decodeOptional(
        map['apiVersionSetId'],
        pulumi.decodeString,
      ),
      authenticationSettings: pulumi.decodeNullableObject(
        map['authenticationSettings'],
        AuthenticationSettingsContractResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      contact: pulumi.decodeNullableObject(
        map['contact'],
        ApiContactInformationResponse.fromMap,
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
      isCurrent: pulumi.decodeOptional(map['isCurrent'], pulumi.decodeBool),
      isOnline: pulumi.decodeOptional(map['isOnline'], pulumi.decodeBool),
      license: pulumi.decodeNullableObject(
        map['license'],
        ApiLicenseInformationResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
      protocols: pulumi.decodeOptional(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceUrl: pulumi.decodeOptional(map['serviceUrl'], pulumi.decodeString),
      sourceApiId: pulumi.decodeOptional(
        map['sourceApiId'],
        pulumi.decodeString,
      ),
      subscriptionKeyParameterNames: pulumi.decodeNullableObject(
        map['subscriptionKeyParameterNames'],
        SubscriptionKeyParameterNamesContractResponse.fromMap,
      ),
      subscriptionRequired: pulumi.decodeOptional(
        map['subscriptionRequired'],
        pulumi.decodeBool,
      ),
      termsOfServiceUrl: pulumi.decodeOptional(
        map['termsOfServiceUrl'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
