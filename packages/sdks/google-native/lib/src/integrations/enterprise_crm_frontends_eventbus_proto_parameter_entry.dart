// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_frontends_eventbus_proto_parameter_entry_data_type.dart';
import 'enterprise_crm_frontends_eventbus_proto_parameter_value_type.dart';

/// Key-value pair of EventBus parameters.
class const EnterpriseCrmFrontendsEventbusProtoParameterEntry({
  /// Explicitly getting the type of the parameter.
  final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoParameterEntryDataType?
  >?
  dataType,

  /// Key is used to retrieve the corresponding parameter value. This should be unique for a given fired event. These parameters must be predefined in the workflow definition.
  final pulumi.Input<String?>? key,

  /// Values for the defined keys. Each value can either be string, int, double or any proto message.
  final pulumi.Input<EnterpriseCrmFrontendsEventbusProtoParameterValueType?>?
  value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataType':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoParameterEntryDataType,
            String
          >(dataType, (value) => value.wireValue),
      'key': ?key,
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoParameterValueType,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataType: pulumi.decodeEnumOptionalInput(
        map['dataType'],
        EnterpriseCrmFrontendsEventbusProtoParameterEntryDataType.fromValue,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeOptionalObjectInput(
        map['value'],
        EnterpriseCrmFrontendsEventbusProtoParameterValueType.fromMap,
      ),
    );
  }
}
