// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_test_geolocation_response.dart';
import 'web_test_properties_configuration_response.dart';
import 'web_test_properties_request_response.dart';
import 'web_test_properties_validation_rules_response.dart';

/// Result data returned by getWebTest.
class GetWebTestResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// An XML configuration specification for a WebTest.
  final WebTestPropertiesConfigurationResponse? configuration;

  /// User defined description for this WebTest.
  final String? description;

  /// Is the test actively being monitored.
  final bool? enabled;

  /// Interval in seconds between test runs for this WebTest. Default value is 300.
  final int? frequency;

  /// Azure resource Id
  final String? id;

  /// The kind of WebTest that this web test watches. Choices are ping, multistep and standard.
  final String? kind;

  /// Resource location
  final String? location;

  /// A list of where to physically run the tests from to give global coverage for accessibility of your application.
  final List<WebTestGeolocationResponse>? locations;

  /// Azure resource name
  final String? name;

  /// Current state of this component, whether or not is has been provisioned within the resource group it is defined. Users cannot change this value but are able to read from it. Values will include Succeeded, Deploying, Canceled, and Failed.
  final String? provisioningState;

  /// The collection of request properties
  final WebTestPropertiesRequestResponse? request;

  /// Allow for retries should this WebTest fail.
  final bool? retryEnabled;

  /// Unique ID of this WebTest. This is typically the same value as the Name field.
  final String? syntheticMonitorId;

  /// Resource tags
  final Map<String, String>? tags;

  /// Seconds until this WebTest will timeout and fail. Default value is 30.
  final int? timeout;

  /// Azure resource type
  final String? type;

  /// The collection of validation rule properties
  final WebTestPropertiesValidationRulesResponse? validationRules;

  /// The kind of web test this is, valid choices are ping, multistep and standard.
  final String? webTestKind;

  /// User defined name if this WebTest.
  final String? webTestName;

  /// Creates a new [GetWebTestResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [configuration] An XML configuration specification for a WebTest.
  /// [description] User defined description for this WebTest.
  /// [enabled] Is the test actively being monitored.
  /// [frequency] Interval in seconds between test runs for this WebTest. Default value is 300.
  /// [id] Azure resource Id
  /// [kind] The kind of WebTest that this web test watches. Choices are ping, multistep and standard.
  /// [location] Resource location
  /// [locations] A list of where to physically run the tests from to give global coverage for accessibility of your application.
  /// [name] Azure resource name
  /// [provisioningState] Current state of this component, whether or not is has been provisioned within the resource group it is defined. Users cannot change this value but are able to read from it. Values will include Succeeded, Deploying, Canceled, and Failed.
  /// [request] The collection of request properties
  /// [retryEnabled] Allow for retries should this WebTest fail.
  /// [syntheticMonitorId] Unique ID of this WebTest. This is typically the same value as the Name field.
  /// [tags] Resource tags
  /// [timeout] Seconds until this WebTest will timeout and fail. Default value is 30.
  /// [type] Azure resource type
  /// [validationRules] The collection of validation rule properties
  /// [webTestKind] The kind of web test this is, valid choices are ping, multistep and standard.
  /// [webTestName] User defined name if this WebTest.
  new({
    this.azureApiVersion,
    this.configuration,
    this.description,
    this.enabled,
    int? frequency,
    this.id,
    String? kind,
    this.location,
    this.locations,
    this.name,
    this.provisioningState,
    this.request,
    this.retryEnabled,
    this.syntheticMonitorId,
    this.tags,
    int? timeout,
    this.type,
    this.validationRules,
    String? webTestKind,
    this.webTestName,
  }) : frequency = frequency ?? 300,
       kind = kind ?? 'ping',
       timeout = timeout ?? 30,
       webTestKind = webTestKind ?? 'ping';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'configuration': ?configuration?.toMap(),
      'description': ?description,
      'enabled': ?enabled,
      'frequency': ?frequency,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'locations': ?switch (locations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            WebTestGeolocationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'provisioningState': ?provisioningState,
      'request': ?request?.toMap(),
      'retryEnabled': ?retryEnabled,
      'syntheticMonitorId': ?syntheticMonitorId,
      'tags': ?tags,
      'timeout': ?timeout,
      'type': ?type,
      'validationRules': ?validationRules?.toMap(),
      'webTestKind': ?webTestKind,
      'webTestName': ?webTestName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      configuration: pulumi.decodeNullableObject(
        map['configuration'],
        WebTestPropertiesConfigurationResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      frequency: pulumi.decodeOptional(map['frequency'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      locations: pulumi.decodeOptional(
        map['locations'],
        (value) =>
            pulumi.decodeObjectList(value, WebTestGeolocationResponse.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      request: pulumi.decodeNullableObject(
        map['request'],
        WebTestPropertiesRequestResponse.fromMap,
      ),
      retryEnabled: pulumi.decodeOptional(
        map['retryEnabled'],
        pulumi.decodeBool,
      ),
      syntheticMonitorId: pulumi.decodeOptional(
        map['syntheticMonitorId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeout: pulumi.decodeOptional(map['timeout'], pulumi.decodeInt),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      validationRules: pulumi.decodeNullableObject(
        map['validationRules'],
        WebTestPropertiesValidationRulesResponse.fromMap,
      ),
      webTestKind: pulumi.decodeOptional(
        map['webTestKind'],
        pulumi.decodeString,
      ),
      webTestName: pulumi.decodeOptional(
        map['webTestName'],
        pulumi.decodeString,
      ),
    );
  }
}
