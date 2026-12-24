// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'request_configuration.dart';
import 'string_string_key_value_pair.dart';

/// InferenceEndpoint configuration
class const InferenceEndpoint({
  /// [Required] Authentication mode for the endpoint.
  required final pulumi.Input<dynamic> authMode,

  /// Description of the resource.
  final pulumi.Input<String?>? description,

  /// [Required] Group within the same pool with which this endpoint needs to be associated with.
  required final pulumi.Input<String> groupName,

  /// Property dictionary. Properties can be added, but not removed or altered.
  final pulumi.Input<List<StringStringKeyValuePair>?>? properties,

  /// RequestConfiguration for endpoint.
  final pulumi.Input<RequestConfiguration?>? requestConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMode': authMode,
      'description': ?description,
      'groupName': groupName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            List<StringStringKeyValuePair>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  StringStringKeyValuePair,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RequestConfiguration,
            Map<String, dynamic>
          >(requestConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMode: pulumi.decodeInput(map['authMode'], (value) => value),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) =>
            pulumi.decodeObjectList(value, StringStringKeyValuePair.fromMap),
      ),
      requestConfiguration: pulumi.decodeOptionalObjectInput(
        map['requestConfiguration'],
        RequestConfiguration.fromMap,
      ),
    );
  }
}
