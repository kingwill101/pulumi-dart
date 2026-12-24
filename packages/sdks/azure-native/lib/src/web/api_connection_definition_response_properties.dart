// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_connection_test_link_response.dart';
import 'api_reference_response.dart';
import 'connection_status_definition_response.dart';

class const ApiConnectionDefinitionResponseProperties({
  final pulumi.Input<ApiReferenceResponse?>? api,

  /// Timestamp of last connection change
  final pulumi.Input<String?>? changedTime,

  /// Timestamp of the connection creation
  final pulumi.Input<String?>? createdTime,

  /// Dictionary of custom parameter values
  final pulumi.Input<Map<String, String>?>? customParameterValues,

  /// Display name
  final pulumi.Input<String?>? displayName,

  /// Dictionary of nonsecret parameter values
  final pulumi.Input<Map<String, String>?>? nonSecretParameterValues,

  /// Dictionary of parameter values
  final pulumi.Input<Map<String, String>?>? parameterValues,

  /// Status of the connection
  final pulumi.Input<List<ConnectionStatusDefinitionResponse>?>? statuses,

  /// Links to test the API connection
  final pulumi.Input<List<ApiConnectionTestLinkResponse>?>? testLinks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'api':
          ?pulumi.Input.mapOptionalInputValue<
            ApiReferenceResponse,
            Map<String, dynamic>
          >(api, (value) => value.toMap()),
      'changedTime': ?changedTime,
      'createdTime': ?createdTime,
      'customParameterValues': ?customParameterValues,
      'displayName': ?displayName,
      'nonSecretParameterValues': ?nonSecretParameterValues,
      'parameterValues': ?parameterValues,
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionStatusDefinitionResponse>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionStatusDefinitionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'testLinks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiConnectionTestLinkResponse>,
            List<Map<String, dynamic>>
          >(
            testLinks,
            (value) =>
                pulumi.Input.encodeList<
                  ApiConnectionTestLinkResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      api: pulumi.decodeOptionalObjectInput(
        map['api'],
        ApiReferenceResponse.fromMap,
      ),
      changedTime: pulumi.decodeOptionalInput(
        map['changedTime'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      customParameterValues: pulumi.decodeOptionalInput(
        map['customParameterValues'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      nonSecretParameterValues: pulumi.decodeOptionalInput(
        map['nonSecretParameterValues'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      parameterValues: pulumi.decodeOptionalInput(
        map['parameterValues'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionStatusDefinitionResponse.fromMap,
        ),
      ),
      testLinks: pulumi.decodeOptionalInput(
        map['testLinks'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiConnectionTestLinkResponse.fromMap,
        ),
      ),
    );
  }
}
