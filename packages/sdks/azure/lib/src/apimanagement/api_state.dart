// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_contact.dart';
import 'api_import.dart';
import 'api_license.dart';
import 'api_oauth2_authorization.dart';
import 'api_openid_authentication.dart';
import 'api_subscription_key_parameter_names.dart';

/// Input properties used for looking up and filtering Api resources.
class const ApiState({
  /// The Name of the API Management Service where this API should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? apiManagementName,

  /// Type of API. Possible values are `graphql`, `http`, `soap`, and `websocket`. Defaults to `http`.
  final pulumi.Input<String?>? apiType,

  /// A `contact` block as documented below.
  final pulumi.Input<ApiContact?>? contact,

  /// A description of the API Management API, which may include HTML formatting tags.
  final pulumi.Input<String?>? description,

  /// The display name of the API.
  final pulumi.Input<String?>? displayName,

  /// A `import` block as documented below.
  ///
  /// &gt; **Note:** The `displayName`, `description`, `contact`, and `license` fields can be imported by the `import` block, which might cause a drift if these fields are set along with the `import` block.
  final pulumi.Input<ApiImport?>? import,

  /// Is this the current API Revision?
  final pulumi.Input<bool?>? isCurrent,

  /// Is this API Revision online/accessible via the Gateway?
  final pulumi.Input<bool?>? isOnline,

  /// A `license` block as documented below.
  final pulumi.Input<ApiLicense?>? license,

  /// The name of the API Management API. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// An `oauth2Authorization` block as documented below.
  final pulumi.Input<ApiOauth2Authorization?>? oauth2Authorization,

  /// An `openidAuthentication` block as documented below.
  final pulumi.Input<ApiOpenidAuthentication?>? openidAuthentication,

  /// The Path for this API Management API, which is a relative URL which uniquely identifies this API and all of its resource paths within the API Management Service.
  final pulumi.Input<String?>? path,

  /// A list of protocols the operations in this API can be invoked. Possible values are `http`, `https`, `ws`, and `wss`.
  ///
  /// &gt; **Note:** `displayName`, `path` and `protocols` are required when `sourceApiId` is not set.
  final pulumi.Input<List<String>?>? protocols,

  /// The Name of the Resource Group where the API Management API exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The Revision which used for this API. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? revision,

  /// The description of the API Revision of the API Management API.
  final pulumi.Input<String?>? revisionDescription,

  /// Absolute URL of the backend service implementing this API.
  ///
  /// &gt; **Note:** The `serviceUrl` is required when `apiType` is specified as `websocket`.
  final pulumi.Input<String?>? serviceUrl,

  /// The API id of the source API, which could be in format `azurerm_api_management_api.example.id` or in format `azurerm_api_management_api.example.id;rev=1`
  final pulumi.Input<String?>? sourceApiId,

  /// A `subscriptionKeyParameterNames` block as documented below.
  final pulumi.Input<ApiSubscriptionKeyParameterNames?>?
  subscriptionKeyParameterNames,

  /// Should this API require a subscription key? Defaults to `true`.
  final pulumi.Input<bool?>? subscriptionRequired,

  /// Absolute URL of the Terms of Service for the API.
  final pulumi.Input<String?>? termsOfServiceUrl,

  /// The Version number of this API, if this API is versioned.
  final pulumi.Input<String?>? version,

  /// The description of the API Version of the API Management API.
  final pulumi.Input<String?>? versionDescription,

  /// The ID of the Version Set which this API is associated with.
  ///
  /// &gt; **Note:** When `version` is set, `versionSetId` must also be specified
  final pulumi.Input<String?>? versionSetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': ?apiManagementName,
      'apiType': ?apiType,
      'contact':
          ?pulumi.Input.mapOptionalInputValue<ApiContact, Map<String, dynamic>>(
            contact,
            (value) => value.toMap(),
          ),
      'description': ?description,
      'displayName': ?displayName,
      'import':
          ?pulumi.Input.mapOptionalInputValue<ApiImport, Map<String, dynamic>>(
            import,
            (value) => value.toMap(),
          ),
      'isCurrent': ?isCurrent,
      'isOnline': ?isOnline,
      'license':
          ?pulumi.Input.mapOptionalInputValue<ApiLicense, Map<String, dynamic>>(
            license,
            (value) => value.toMap(),
          ),
      'name': ?name,
      'oauth2Authorization':
          ?pulumi.Input.mapOptionalInputValue<
            ApiOauth2Authorization,
            Map<String, dynamic>
          >(oauth2Authorization, (value) => value.toMap()),
      'openidAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            ApiOpenidAuthentication,
            Map<String, dynamic>
          >(openidAuthentication, (value) => value.toMap()),
      'path': ?path,
      'protocols': ?protocols,
      'resourceGroupName': ?resourceGroupName,
      'revision': ?revision,
      'revisionDescription': ?revisionDescription,
      'serviceUrl': ?serviceUrl,
      'sourceApiId': ?sourceApiId,
      'subscriptionKeyParameterNames':
          ?pulumi.Input.mapOptionalInputValue<
            ApiSubscriptionKeyParameterNames,
            Map<String, dynamic>
          >(subscriptionKeyParameterNames, (value) => value.toMap()),
      'subscriptionRequired': ?subscriptionRequired,
      'termsOfServiceUrl': ?termsOfServiceUrl,
      'version': ?version,
      'versionDescription': ?versionDescription,
      'versionSetId': ?versionSetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeOptionalInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      apiType: pulumi.decodeOptionalInput(map['apiType'], pulumi.decodeString),
      contact: pulumi.decodeOptionalObjectInput(
        map['contact'],
        ApiContact.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      import: pulumi.decodeOptionalObjectInput(
        map['import'],
        ApiImport.fromMap,
      ),
      isCurrent: pulumi.decodeOptionalInput(
        map['isCurrent'],
        pulumi.decodeBool,
      ),
      isOnline: pulumi.decodeOptionalInput(map['isOnline'], pulumi.decodeBool),
      license: pulumi.decodeOptionalObjectInput(
        map['license'],
        ApiLicense.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      oauth2Authorization: pulumi.decodeOptionalObjectInput(
        map['oauth2Authorization'],
        ApiOauth2Authorization.fromMap,
      ),
      openidAuthentication: pulumi.decodeOptionalObjectInput(
        map['openidAuthentication'],
        ApiOpenidAuthentication.fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      protocols: pulumi.decodeOptionalInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeString,
      ),
      revisionDescription: pulumi.decodeOptionalInput(
        map['revisionDescription'],
        pulumi.decodeString,
      ),
      serviceUrl: pulumi.decodeOptionalInput(
        map['serviceUrl'],
        pulumi.decodeString,
      ),
      sourceApiId: pulumi.decodeOptionalInput(
        map['sourceApiId'],
        pulumi.decodeString,
      ),
      subscriptionKeyParameterNames: pulumi.decodeOptionalObjectInput(
        map['subscriptionKeyParameterNames'],
        ApiSubscriptionKeyParameterNames.fromMap,
      ),
      subscriptionRequired: pulumi.decodeOptionalInput(
        map['subscriptionRequired'],
        pulumi.decodeBool,
      ),
      termsOfServiceUrl: pulumi.decodeOptionalInput(
        map['termsOfServiceUrl'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      versionDescription: pulumi.decodeOptionalInput(
        map['versionDescription'],
        pulumi.decodeString,
      ),
      versionSetId: pulumi.decodeOptionalInput(
        map['versionSetId'],
        pulumi.decodeString,
      ),
    );
  }
}
