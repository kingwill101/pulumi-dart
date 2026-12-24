// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_param_spec_entry_config.dart';
import 'enterprise_crm_eventbus_proto_param_spec_entry_proto_definition.dart';
import 'enterprise_crm_eventbus_proto_param_spec_entry_validation_rule.dart';
import 'enterprise_crm_frontends_eventbus_proto_param_spec_entry_data_type.dart';
import 'enterprise_crm_frontends_eventbus_proto_parameter_value_type.dart';

/// Key-value pair of EventBus task parameters. Next id: 13
class const EnterpriseCrmFrontendsEventbusProtoParamSpecEntry({
  /// The FQCN of the Java object this represents. A string, for example, would be "java.lang.String". If this is "java.lang.Object", the parameter can be of any type.
  final pulumi.Input<String?>? className,

  /// If it is a collection of objects, this would be the FCQN of every individual element in the collection. If this is "java.lang.Object", the parameter is a collection of any type.
  final pulumi.Input<String?>? collectionElementClassName,

  /// Optional fields, such as help text and other useful info.
  final pulumi.Input<EnterpriseCrmEventbusProtoParamSpecEntryConfig?>? config,

  /// The data type of the parameter.
  final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoParamSpecEntryDataType?
  >?
  dataType,

  /// Default values for the defined keys. Each value can either be string, int, double or any proto message or a serialized object.
  final pulumi.Input<EnterpriseCrmFrontendsEventbusProtoParameterValueType?>?
  defaultValue,

  /// If set, this entry is deprecated, so further use of this parameter should be prohibited.
  final pulumi.Input<bool?>? isDeprecated,
  final pulumi.Input<bool?>? isOutput,

  /// If the data_type is JSON_VALUE, then this will define its schema.
  final pulumi.Input<String?>? jsonSchema,

  /// Key is used to retrieve the corresponding parameter value. This should be unique for a given task. These parameters must be predefined in the workflow definition.
  final pulumi.Input<String?>? key,

  /// Populated if this represents a proto or proto array.
  final pulumi.Input<EnterpriseCrmEventbusProtoParamSpecEntryProtoDefinition?>?
  protoDef,

  /// If set, the user must provide an input value for this parameter.
  final pulumi.Input<bool?>? required,

  /// Rule used to validate inputs (individual values and collection elements) for this parameter.
  final pulumi.Input<EnterpriseCrmEventbusProtoParamSpecEntryValidationRule?>?
  validationRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'className': ?className,
      'collectionElementClassName': ?collectionElementClassName,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoParamSpecEntryConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'dataType':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoParamSpecEntryDataType,
            String
          >(dataType, (value) => value.wireValue),
      'defaultValue':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoParameterValueType,
            Map<String, dynamic>
          >(defaultValue, (value) => value.toMap()),
      'isDeprecated': ?isDeprecated,
      'isOutput': ?isOutput,
      'jsonSchema': ?jsonSchema,
      'key': ?key,
      'protoDef':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoParamSpecEntryProtoDefinition,
            Map<String, dynamic>
          >(protoDef, (value) => value.toMap()),
      'required': ?required,
      'validationRule':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoParamSpecEntryValidationRule,
            Map<String, dynamic>
          >(validationRule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      className: pulumi.decodeOptionalInput(
        map['className'],
        pulumi.decodeString,
      ),
      collectionElementClassName: pulumi.decodeOptionalInput(
        map['collectionElementClassName'],
        pulumi.decodeString,
      ),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        EnterpriseCrmEventbusProtoParamSpecEntryConfig.fromMap,
      ),
      dataType: pulumi.decodeEnumOptionalInput(
        map['dataType'],
        EnterpriseCrmFrontendsEventbusProtoParamSpecEntryDataType.fromValue,
      ),
      defaultValue: pulumi.decodeOptionalObjectInput(
        map['defaultValue'],
        EnterpriseCrmFrontendsEventbusProtoParameterValueType.fromMap,
      ),
      isDeprecated: pulumi.decodeOptionalInput(
        map['isDeprecated'],
        pulumi.decodeBool,
      ),
      isOutput: pulumi.decodeOptionalInput(map['isOutput'], pulumi.decodeBool),
      jsonSchema: pulumi.decodeOptionalInput(
        map['jsonSchema'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      protoDef: pulumi.decodeOptionalObjectInput(
        map['protoDef'],
        EnterpriseCrmEventbusProtoParamSpecEntryProtoDefinition.fromMap,
      ),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
      validationRule: pulumi.decodeOptionalObjectInput(
        map['validationRule'],
        EnterpriseCrmEventbusProtoParamSpecEntryValidationRule.fromMap,
      ),
    );
  }
}
