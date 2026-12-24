// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standard_web_test_request.dart';
import 'standard_web_test_validation_rules.dart';

/// {@template pulumi_appinsights_standard_web_test_standard_web_test_args_doc}
/// The set of arguments for StandardWebTest.
/// {@endtemplate}
/// {@macro pulumi_appinsights_standard_web_test_standard_web_test_args_doc}
class const StandardWebTestArgs({
  /// The ID of the Application Insights instance on which the WebTest operates. Changing this forces a new Application Insights Standard WebTest to be created.
  required final pulumi.Input<String> applicationInsightsId,

  /// Purpose/user defined descriptive test for this WebTest.
  final pulumi.Input<String?>? description,

  /// Should the WebTest be enabled?
  final pulumi.Input<bool?>? enabled,

  /// Interval in seconds between test runs for this WebTest. Valid options are `300`, `600` and `900`. Defaults to `300`.
  final pulumi.Input<int?>? frequency,

  /// Specifies a list of where to physically run the tests from to give global coverage for accessibility of your application.
  ///
  /// &gt; **Note:** [Valid options for geo locations are described here](https://docs.microsoft.com/azure/azure-monitor/app/monitor-web-app-availability#location-population-tags)
  required final pulumi.Input<List<String>> geoLocations,

  /// The Azure Region where the Application Insights Standard WebTest should exist. Changing this forces a new Application Insights Standard WebTest to be created. It needs to correlate with location of the parent resource (azurerm_application_insights)
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Application Insights Standard WebTest. Changing this forces a new Application Insights Standard WebTest to be created.
  final pulumi.Input<String?>? name,

  /// A `request` block as defined below.
  required final pulumi.Input<StandardWebTestRequest> request,

  /// The name of the Resource Group where the Application Insights Standard WebTest should exist. Changing this forces a new Application Insights Standard WebTest to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Should the retry on WebTest failure be enabled?
  final pulumi.Input<bool?>? retryEnabled,

  /// A mapping of tags which should be assigned to the Application Insights Standard WebTest.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Seconds until this WebTest will timeout and fail. Default is `30`.
  final pulumi.Input<int?>? timeout,

  /// A `validationRules` block as defined below.
  final pulumi.Input<StandardWebTestValidationRules?>? validationRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationInsightsId': applicationInsightsId,
      'description': ?description,
      'enabled': ?enabled,
      'frequency': ?frequency,
      'geoLocations': geoLocations,
      'location': ?location,
      'name': ?name,
      'request':
          pulumi.Input.mapInputValue<
            StandardWebTestRequest,
            Map<String, dynamic>
          >(request, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'retryEnabled': ?retryEnabled,
      'tags': ?tags,
      'timeout': ?timeout,
      'validationRules':
          ?pulumi.Input.mapOptionalInputValue<
            StandardWebTestValidationRules,
            Map<String, dynamic>
          >(validationRules, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationInsightsId: pulumi.decodeInput(
        map['applicationInsightsId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      frequency: pulumi.decodeOptionalInput(map['frequency'], pulumi.decodeInt),
      geoLocations: pulumi.decodeInput(
        map['geoLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      request: pulumi.decodeObjectInput(
        map['request'],
        StandardWebTestRequest.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retryEnabled: pulumi.decodeOptionalInput(
        map['retryEnabled'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
      validationRules: pulumi.decodeOptionalObjectInput(
        map['validationRules'],
        StandardWebTestValidationRules.fromMap,
      ),
    );
  }
}
