// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_test_geolocation.dart';
import 'web_test_kind.dart';
import 'web_test_properties_configuration.dart';
import 'web_test_properties_request.dart';
import 'web_test_properties_validation_rules.dart';

/// {@template pulumi_applicationinsights_web_test_args_doc}
/// The set of arguments for WebTest.
/// {@endtemplate}
/// {@macro pulumi_applicationinsights_web_test_args_doc}
class WebTestArgs {
  /// An XML configuration specification for a WebTest.
  final pulumi.Input<WebTestPropertiesConfiguration?>? configuration;

  /// User defined description for this WebTest.
  final pulumi.Input<String?>? description;

  /// Is the test actively being monitored.
  final pulumi.Input<bool?>? enabled;

  /// Interval in seconds between test runs for this WebTest. Default value is 300.
  final pulumi.Input<int?>? frequency;

  /// The kind of WebTest that this web test watches. Choices are ping, multistep and standard.
  final pulumi.Input<WebTestKind?>? kind;

  /// Resource location
  final pulumi.Input<String?>? location;

  /// A list of where to physically run the tests from to give global coverage for accessibility of your application.
  final pulumi.Input<List<WebTestGeolocation>> locations;

  /// The collection of request properties
  final pulumi.Input<WebTestPropertiesRequest?>? request;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Allow for retries should this WebTest fail.
  final pulumi.Input<bool?>? retryEnabled;

  /// Unique ID of this WebTest. This is typically the same value as the Name field.
  final pulumi.Input<String> syntheticMonitorId;

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags;

  /// Seconds until this WebTest will timeout and fail. Default value is 30.
  final pulumi.Input<int?>? timeout;

  /// The collection of validation rule properties
  final pulumi.Input<WebTestPropertiesValidationRules?>? validationRules;

  /// The kind of web test this is, valid choices are ping, multistep and standard.
  final pulumi.Input<WebTestKind> webTestKind;

  /// User defined name if this WebTest.
  final pulumi.Input<String?>? webTestName;

  /// Creates a new [WebTestArgs].
  /// [configuration] An XML configuration specification for a WebTest.
  /// [description] User defined description for this WebTest.
  /// [enabled] Is the test actively being monitored.
  /// [frequency] Interval in seconds between test runs for this WebTest. Default value is 300.
  /// [kind] The kind of WebTest that this web test watches. Choices are ping, multistep and standard.
  /// [location] Resource location
  /// [locations] A list of where to physically run the tests from to give global coverage for accessibility of your application.
  /// [request] The collection of request properties
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [retryEnabled] Allow for retries should this WebTest fail.
  /// [syntheticMonitorId] Unique ID of this WebTest. This is typically the same value as the Name field.
  /// [tags] Resource tags
  /// [timeout] Seconds until this WebTest will timeout and fail. Default value is 30.
  /// [validationRules] The collection of validation rule properties
  /// [webTestKind] The kind of web test this is, valid choices are ping, multistep and standard.
  /// [webTestName] User defined name if this WebTest.
  new({
    this.configuration,
    this.description,
    this.enabled,
    pulumi.Input<int?>? frequency,
    pulumi.Input<WebTestKind?>? kind,
    this.location,
    required this.locations,
    this.request,
    required this.resourceGroupName,
    this.retryEnabled,
    required this.syntheticMonitorId,
    this.tags,
    pulumi.Input<int?>? timeout,
    this.validationRules,
    pulumi.Input<WebTestKind>? webTestKind,
    this.webTestName,
  }) : frequency = frequency ?? pulumi.Input.fromValue(300),
       kind = kind ?? pulumi.Input.fromValue(WebTestKind.fromValue('ping')),
       timeout = timeout ?? pulumi.Input.fromValue(30),
       webTestKind =
           webTestKind ?? pulumi.Input.fromValue(WebTestKind.fromValue('ping'));

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            WebTestPropertiesConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'description': ?description,
      'enabled': ?enabled,
      'frequency': ?frequency,
      'kind': ?pulumi.Input.mapOptionalInputValue<WebTestKind, String>(
        kind,
        (value) => value.wireValue,
      ),
      'location': ?location,
      'locations':
          pulumi.Input.mapInputValue<
            List<WebTestGeolocation>,
            List<Map<String, dynamic>>
          >(
            locations,
            (value) =>
                pulumi.Input.encodeList<
                  WebTestGeolocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'request':
          ?pulumi.Input.mapOptionalInputValue<
            WebTestPropertiesRequest,
            Map<String, dynamic>
          >(request, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'retryEnabled': ?retryEnabled,
      'syntheticMonitorId': syntheticMonitorId,
      'tags': ?tags,
      'timeout': ?timeout,
      'validationRules':
          ?pulumi.Input.mapOptionalInputValue<
            WebTestPropertiesValidationRules,
            Map<String, dynamic>
          >(validationRules, (value) => value.toMap()),
      'webTestKind': pulumi.Input.mapInputValue<WebTestKind, String>(
        webTestKind,
        (value) => value.wireValue,
      ),
      'webTestName': ?webTestName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        WebTestPropertiesConfiguration.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      frequency: pulumi.decodeOptionalInput(map['frequency'], pulumi.decodeInt),
      kind: pulumi.decodeEnumOptionalInput(map['kind'], WebTestKind.fromValue),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      locations: pulumi.decodeInput(
        map['locations'],
        (value) => pulumi.decodeObjectList(value, WebTestGeolocation.fromMap),
      ),
      request: pulumi.decodeOptionalObjectInput(
        map['request'],
        WebTestPropertiesRequest.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retryEnabled: pulumi.decodeOptionalInput(
        map['retryEnabled'],
        pulumi.decodeBool,
      ),
      syntheticMonitorId: pulumi.decodeInput(
        map['syntheticMonitorId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
      validationRules: pulumi.decodeOptionalObjectInput(
        map['validationRules'],
        WebTestPropertiesValidationRules.fromMap,
      ),
      webTestKind: pulumi.decodeEnumInput(
        map['webTestKind'],
        WebTestKind.fromValue,
      ),
      webTestName: pulumi.decodeOptionalInput(
        map['webTestName'],
        pulumi.decodeString,
      ),
    );
  }
}
