// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_contact_information.dart';
import 'api_create_or_update_properties_wsdl_selector.dart';
import 'api_license_information.dart';
import 'api_version_set_contract_details.dart';
import 'authentication_settings_contract.dart';
import 'subscription_key_parameter_names_contract.dart';

/// {@template pulumi_apimanagement_workspace_api_args_doc}
/// The set of arguments for WorkspaceApi.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_workspace_api_args_doc}
class const WorkspaceApiArgs({
  /// API revision identifier. Must be unique in the current API Management service instance. Non-current revision has ;rev=n as a suffix where n is the revision number.
  final pulumi.Input<String?>? apiId,

  /// Describes the revision of the API. If no value is provided, default revision 1 is created
  final pulumi.Input<String?>? apiRevision,

  /// Description of the API Revision.
  final pulumi.Input<String?>? apiRevisionDescription,

  /// Type of API.
  final pulumi.Input<dynamic>? apiType,

  /// Indicates the version identifier of the API if the API is versioned
  final pulumi.Input<String?>? apiVersion,

  /// Description of the API Version.
  final pulumi.Input<String?>? apiVersionDescription,

  /// Version set details
  final pulumi.Input<ApiVersionSetContractDetails?>? apiVersionSet,

  /// A resource identifier for the related ApiVersionSet.
  final pulumi.Input<String?>? apiVersionSetId,

  /// Collection of authentication settings included into this API.
  final pulumi.Input<AuthenticationSettingsContract?>? authenticationSettings,

  /// Contact information for the API.
  final pulumi.Input<ApiContactInformation?>? contact,

  /// Description of the API. May include HTML formatting tags.
  final pulumi.Input<String?>? description,

  /// API name. Must be 1 to 300 characters long.
  final pulumi.Input<String?>? displayName,

  /// Format of the Content in which the API is getting imported. New formats can be added in the future
  final pulumi.Input<dynamic>? format,

  /// Indicates if API revision is current api revision.
  final pulumi.Input<bool?>? isCurrent,

  /// License information for the API.
  final pulumi.Input<ApiLicenseInformation?>? license,

  /// Relative URL uniquely identifying this API and all of its resource paths within the API Management service instance. It is appended to the API endpoint base URL specified during the service instance creation to form a public URL for this API.
  required final pulumi.Input<String> path,

  /// Describes on which protocols the operations in this API can be invoked.
  final pulumi.Input<List<dynamic>?>? protocols,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Absolute URL of the backend service implementing this API. Cannot be more than 2000 characters long.
  final pulumi.Input<String?>? serviceUrl,

  /// Type of API to create.
  /// * `http` creates a REST API
  /// * `soap` creates a SOAP pass-through API
  /// * `websocket` creates websocket API
  /// * `graphql` creates GraphQL API.
  /// New types can be added in the future.
  final pulumi.Input<dynamic>? soapApiType,

  /// API identifier of the source API.
  final pulumi.Input<String?>? sourceApiId,

  /// Protocols over which API is made available.
  final pulumi.Input<SubscriptionKeyParameterNamesContract?>?
  subscriptionKeyParameterNames,

  /// Specifies whether an API or Product subscription is required for accessing the API.
  final pulumi.Input<bool?>? subscriptionRequired,

  /// A URL to the Terms of Service for the API. MUST be in the format of a URL.
  final pulumi.Input<String?>? termsOfServiceUrl,

  /// Strategy of translating required query parameters to template ones. By default has value 'template'. Possible values: 'template', 'query'
  final pulumi.Input<dynamic>? translateRequiredQueryParametersConduct,

  /// Content value when Importing an API.
  final pulumi.Input<String?>? value,

  /// Workspace identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> workspaceId,

  /// Criteria to limit import of WSDL to a subset of the document.
  final pulumi.Input<ApiCreateOrUpdatePropertiesWsdlSelector?>? wsdlSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': ?apiId,
      'apiRevision': ?apiRevision,
      'apiRevisionDescription': ?apiRevisionDescription,
      'apiType': ?apiType,
      'apiVersion': ?apiVersion,
      'apiVersionDescription': ?apiVersionDescription,
      'apiVersionSet':
          ?pulumi.Input.mapOptionalInputValue<
            ApiVersionSetContractDetails,
            Map<String, dynamic>
          >(apiVersionSet, (value) => value.toMap()),
      'apiVersionSetId': ?apiVersionSetId,
      'authenticationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AuthenticationSettingsContract,
            Map<String, dynamic>
          >(authenticationSettings, (value) => value.toMap()),
      'contact':
          ?pulumi.Input.mapOptionalInputValue<
            ApiContactInformation,
            Map<String, dynamic>
          >(contact, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'format': ?format,
      'isCurrent': ?isCurrent,
      'license':
          ?pulumi.Input.mapOptionalInputValue<
            ApiLicenseInformation,
            Map<String, dynamic>
          >(license, (value) => value.toMap()),
      'path': path,
      'protocols': ?protocols,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'serviceUrl': ?serviceUrl,
      'soapApiType': ?soapApiType,
      'sourceApiId': ?sourceApiId,
      'subscriptionKeyParameterNames':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionKeyParameterNamesContract,
            Map<String, dynamic>
          >(subscriptionKeyParameterNames, (value) => value.toMap()),
      'subscriptionRequired': ?subscriptionRequired,
      'termsOfServiceUrl': ?termsOfServiceUrl,
      'translateRequiredQueryParametersConduct':
          ?translateRequiredQueryParametersConduct,
      'value': ?value,
      'workspaceId': workspaceId,
      'wsdlSelector':
          ?pulumi.Input.mapOptionalInputValue<
            ApiCreateOrUpdatePropertiesWsdlSelector,
            Map<String, dynamic>
          >(wsdlSelector, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeOptionalInput(map['apiId'], pulumi.decodeString),
      apiRevision: pulumi.decodeOptionalInput(
        map['apiRevision'],
        pulumi.decodeString,
      ),
      apiRevisionDescription: pulumi.decodeOptionalInput(
        map['apiRevisionDescription'],
        pulumi.decodeString,
      ),
      apiType: pulumi.decodeOptionalInput(map['apiType'], (value) => value),
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      apiVersionDescription: pulumi.decodeOptionalInput(
        map['apiVersionDescription'],
        pulumi.decodeString,
      ),
      apiVersionSet: pulumi.decodeOptionalObjectInput(
        map['apiVersionSet'],
        ApiVersionSetContractDetails.fromMap,
      ),
      apiVersionSetId: pulumi.decodeOptionalInput(
        map['apiVersionSetId'],
        pulumi.decodeString,
      ),
      authenticationSettings: pulumi.decodeOptionalObjectInput(
        map['authenticationSettings'],
        AuthenticationSettingsContract.fromMap,
      ),
      contact: pulumi.decodeOptionalObjectInput(
        map['contact'],
        ApiContactInformation.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptionalInput(map['format'], (value) => value),
      isCurrent: pulumi.decodeOptionalInput(
        map['isCurrent'],
        pulumi.decodeBool,
      ),
      license: pulumi.decodeOptionalObjectInput(
        map['license'],
        ApiLicenseInformation.fromMap,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      protocols: pulumi.decodeOptionalInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      serviceUrl: pulumi.decodeOptionalInput(
        map['serviceUrl'],
        pulumi.decodeString,
      ),
      soapApiType: pulumi.decodeOptionalInput(
        map['soapApiType'],
        (value) => value,
      ),
      sourceApiId: pulumi.decodeOptionalInput(
        map['sourceApiId'],
        pulumi.decodeString,
      ),
      subscriptionKeyParameterNames: pulumi.decodeOptionalObjectInput(
        map['subscriptionKeyParameterNames'],
        SubscriptionKeyParameterNamesContract.fromMap,
      ),
      subscriptionRequired: pulumi.decodeOptionalInput(
        map['subscriptionRequired'],
        pulumi.decodeBool,
      ),
      termsOfServiceUrl: pulumi.decodeOptionalInput(
        map['termsOfServiceUrl'],
        pulumi.decodeString,
      ),
      translateRequiredQueryParametersConduct: pulumi.decodeOptionalInput(
        map['translateRequiredQueryParametersConduct'],
        (value) => value,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
      wsdlSelector: pulumi.decodeOptionalObjectInput(
        map['wsdlSelector'],
        ApiCreateOrUpdatePropertiesWsdlSelector.fromMap,
      ),
    );
  }
}
