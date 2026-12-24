// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_value_type_response.dart';

/// Integration Parameter is defined in the integration config and are used to provide information about data types of the expected parameters and provide any default values if needed. They can also be used to add custom attributes. These are static in nature and should not be used for dynamic event definition.
class const GoogleCloudIntegrationsV1alphaIntegrationParameterResponse({
  /// Type of the parameter.
  required final pulumi.Input<String> dataType,

  /// Default values for the defined keys. Each value can either be string, int, double or any proto message or a serialized object.
  required final pulumi.Input<GoogleCloudIntegrationsV1alphaValueTypeResponse>
  defaultValue,

  /// The name (without prefix) to be displayed in the UI for this parameter. E.g. if the key is "foo.bar.myName", then the name would be "myName".
  required final pulumi.Input<String> displayName,

  /// Specifies the input/output type for the parameter.
  required final pulumi.Input<String> inputOutputType,

  /// Whether this parameter is a transient parameter.
  required final pulumi.Input<bool> isTransient,

  /// This schema will be used to validate runtime JSON-typed values of this parameter.
  required final pulumi.Input<String> jsonSchema,

  /// Key is used to retrieve the corresponding parameter value. This should be unique for a given fired event. These parameters must be predefined in the integration definition.
  required final pulumi.Input<String> key,

  /// The identifier of the node (TaskConfig/TriggerConfig) this parameter was produced by, if it is a transient param or a copy of an input param.
  required final pulumi.Input<String> producer,

  /// Searchable in the execution log or not.
  required final pulumi.Input<bool> searchable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataType': dataType,
      'defaultValue':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaValueTypeResponse,
            Map<String, dynamic>
          >(defaultValue, (value) => value.toMap()),
      'displayName': displayName,
      'inputOutputType': inputOutputType,
      'isTransient': isTransient,
      'jsonSchema': jsonSchema,
      'key': key,
      'producer': producer,
      'searchable': searchable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataType: pulumi.decodeInput(map['dataType'], pulumi.decodeString),
      defaultValue: pulumi.decodeObjectInput(
        map['defaultValue'],
        GoogleCloudIntegrationsV1alphaValueTypeResponse.fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      inputOutputType: pulumi.decodeInput(
        map['inputOutputType'],
        pulumi.decodeString,
      ),
      isTransient: pulumi.decodeInput(map['isTransient'], pulumi.decodeBool),
      jsonSchema: pulumi.decodeInput(map['jsonSchema'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      producer: pulumi.decodeInput(map['producer'], pulumi.decodeString),
      searchable: pulumi.decodeInput(map['searchable'], pulumi.decodeBool),
    );
  }
}
