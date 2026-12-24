// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_log_settings_response.dart';
import 'enterprise_crm_eventbus_proto_value_type_response.dart';

/// Attributes are additional options that can be associated with each event property. For more information, see
class const EnterpriseCrmEventbusProtoAttributesResponse({
  /// Things like URL, Email, Currency, Timestamp (rather than string, int64...)
  required final pulumi.Input<String> dataType,

  /// Used to define defaults.
  required final pulumi.Input<EnterpriseCrmEventbusProtoValueTypeResponse>
  defaultValue,

  /// Required for event execution. The validation will be done by the event bus when the event is triggered.
  required final pulumi.Input<bool> isRequired,

  /// Used to indicate if a ParameterEntry should be converted to ParamIndexes for ST-Spanner full-text search. DEPRECATED: use searchable.
  required final pulumi.Input<bool> isSearchable,

  /// See
  required final pulumi.Input<EnterpriseCrmEventbusProtoLogSettingsResponse>
  logSettings,

  /// Used to indicate if the ParameterEntry is a read only field or not.
  required final pulumi.Input<bool> readOnly,
  required final pulumi.Input<String> searchable,

  /// List of tasks that can view this property, if empty then all.
  required final pulumi.Input<List<String>> taskVisibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataType': dataType,
      'defaultValue':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoValueTypeResponse,
            Map<String, dynamic>
          >(defaultValue, (value) => value.toMap()),
      'isRequired': isRequired,
      'isSearchable': isSearchable,
      'logSettings':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoLogSettingsResponse,
            Map<String, dynamic>
          >(logSettings, (value) => value.toMap()),
      'readOnly': readOnly,
      'searchable': searchable,
      'taskVisibility': taskVisibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataType: pulumi.decodeInput(map['dataType'], pulumi.decodeString),
      defaultValue: pulumi.decodeObjectInput(
        map['defaultValue'],
        EnterpriseCrmEventbusProtoValueTypeResponse.fromMap,
      ),
      isRequired: pulumi.decodeInput(map['isRequired'], pulumi.decodeBool),
      isSearchable: pulumi.decodeInput(map['isSearchable'], pulumi.decodeBool),
      logSettings: pulumi.decodeObjectInput(
        map['logSettings'],
        EnterpriseCrmEventbusProtoLogSettingsResponse.fromMap,
      ),
      readOnly: pulumi.decodeInput(map['readOnly'], pulumi.decodeBool),
      searchable: pulumi.decodeInput(map['searchable'], pulumi.decodeString),
      taskVisibility: pulumi.decodeInput(
        map['taskVisibility'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
