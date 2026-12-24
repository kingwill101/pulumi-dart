// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_attributes_data_type.dart';
import 'enterprise_crm_eventbus_proto_attributes_searchable.dart';
import 'enterprise_crm_eventbus_proto_log_settings.dart';
import 'enterprise_crm_eventbus_proto_value_type.dart';

/// Attributes are additional options that can be associated with each event property. For more information, see
class const EnterpriseCrmEventbusProtoAttributes({
  /// Things like URL, Email, Currency, Timestamp (rather than string, int64...)
  final pulumi.Input<EnterpriseCrmEventbusProtoAttributesDataType?>? dataType,

  /// Used to define defaults.
  final pulumi.Input<EnterpriseCrmEventbusProtoValueType?>? defaultValue,

  /// Required for event execution. The validation will be done by the event bus when the event is triggered.
  final pulumi.Input<bool?>? isRequired,

  /// Used to indicate if a ParameterEntry should be converted to ParamIndexes for ST-Spanner full-text search. DEPRECATED: use searchable.
  final pulumi.Input<bool?>? isSearchable,

  /// See
  final pulumi.Input<EnterpriseCrmEventbusProtoLogSettings?>? logSettings,

  /// Used to indicate if the ParameterEntry is a read only field or not.
  final pulumi.Input<bool?>? readOnly,
  final pulumi.Input<EnterpriseCrmEventbusProtoAttributesSearchable?>?
  searchable,

  /// List of tasks that can view this property, if empty then all.
  final pulumi.Input<List<String>?>? taskVisibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataType':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoAttributesDataType,
            String
          >(dataType, (value) => value.wireValue),
      'defaultValue':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoValueType,
            Map<String, dynamic>
          >(defaultValue, (value) => value.toMap()),
      'isRequired': ?isRequired,
      'isSearchable': ?isSearchable,
      'logSettings':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoLogSettings,
            Map<String, dynamic>
          >(logSettings, (value) => value.toMap()),
      'readOnly': ?readOnly,
      'searchable':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoAttributesSearchable,
            String
          >(searchable, (value) => value.wireValue),
      'taskVisibility': ?taskVisibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataType: pulumi.decodeEnumOptionalInput(
        map['dataType'],
        EnterpriseCrmEventbusProtoAttributesDataType.fromValue,
      ),
      defaultValue: pulumi.decodeOptionalObjectInput(
        map['defaultValue'],
        EnterpriseCrmEventbusProtoValueType.fromMap,
      ),
      isRequired: pulumi.decodeOptionalInput(
        map['isRequired'],
        pulumi.decodeBool,
      ),
      isSearchable: pulumi.decodeOptionalInput(
        map['isSearchable'],
        pulumi.decodeBool,
      ),
      logSettings: pulumi.decodeOptionalObjectInput(
        map['logSettings'],
        EnterpriseCrmEventbusProtoLogSettings.fromMap,
      ),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      searchable: pulumi.decodeEnumOptionalInput(
        map['searchable'],
        EnterpriseCrmEventbusProtoAttributesSearchable.fromValue,
      ),
      taskVisibility: pulumi.decodeOptionalInput(
        map['taskVisibility'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
