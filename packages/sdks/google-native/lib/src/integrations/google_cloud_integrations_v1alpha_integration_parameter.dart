// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_integration_parameter_data_type.dart';
import 'google_cloud_integrations_v1alpha_integration_parameter_input_output_type.dart';
import 'google_cloud_integrations_v1alpha_value_type.dart';

/// Integration Parameter is defined in the integration config and are used to provide information about data types of the expected parameters and provide any default values if needed. They can also be used to add custom attributes. These are static in nature and should not be used for dynamic event definition.
class const GoogleCloudIntegrationsV1alphaIntegrationParameter({
  /// Type of the parameter.
  final pulumi.Input<
    GoogleCloudIntegrationsV1alphaIntegrationParameterDataType?
  >?
  dataType,

  /// Default values for the defined keys. Each value can either be string, int, double or any proto message or a serialized object.
  final pulumi.Input<GoogleCloudIntegrationsV1alphaValueType?>? defaultValue,

  /// The name (without prefix) to be displayed in the UI for this parameter. E.g. if the key is "foo.bar.myName", then the name would be "myName".
  final pulumi.Input<String?>? displayName,

  /// Specifies the input/output type for the parameter.
  final pulumi.Input<
    GoogleCloudIntegrationsV1alphaIntegrationParameterInputOutputType?
  >?
  inputOutputType,

  /// Whether this parameter is a transient parameter.
  final pulumi.Input<bool?>? isTransient,

  /// This schema will be used to validate runtime JSON-typed values of this parameter.
  final pulumi.Input<String?>? jsonSchema,

  /// Key is used to retrieve the corresponding parameter value. This should be unique for a given fired event. These parameters must be predefined in the integration definition.
  final pulumi.Input<String?>? key,

  /// The identifier of the node (TaskConfig/TriggerConfig) this parameter was produced by, if it is a transient param or a copy of an input param.
  final pulumi.Input<String?>? producer,

  /// Searchable in the execution log or not.
  final pulumi.Input<bool?>? searchable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaIntegrationParameterDataType,
            String
          >(dataType, (value) => value.wireValue),
      'defaultValue':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaValueType,
            Map<String, dynamic>
          >(defaultValue, (value) => value.toMap()),
      'displayName': ?displayName,
      'inputOutputType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaIntegrationParameterInputOutputType,
            String
          >(inputOutputType, (value) => value.wireValue),
      'isTransient': ?isTransient,
      'jsonSchema': ?jsonSchema,
      'key': ?key,
      'producer': ?producer,
      'searchable': ?searchable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataType: pulumi.decodeEnumOptionalInput(
        map['dataType'],
        GoogleCloudIntegrationsV1alphaIntegrationParameterDataType.fromValue,
      ),
      defaultValue: pulumi.decodeOptionalObjectInput(
        map['defaultValue'],
        GoogleCloudIntegrationsV1alphaValueType.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      inputOutputType: pulumi.decodeEnumOptionalInput(
        map['inputOutputType'],
        GoogleCloudIntegrationsV1alphaIntegrationParameterInputOutputType
            .fromValue,
      ),
      isTransient: pulumi.decodeOptionalInput(
        map['isTransient'],
        pulumi.decodeBool,
      ),
      jsonSchema: pulumi.decodeOptionalInput(
        map['jsonSchema'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      producer: pulumi.decodeOptionalInput(
        map['producer'],
        pulumi.decodeString,
      ),
      searchable: pulumi.decodeOptionalInput(
        map['searchable'],
        pulumi.decodeBool,
      ),
    );
  }
}
