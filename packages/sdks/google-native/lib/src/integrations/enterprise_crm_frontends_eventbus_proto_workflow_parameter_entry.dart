// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_attributes.dart';
import 'enterprise_crm_eventbus_proto_node_identifier.dart';
import 'enterprise_crm_frontends_eventbus_proto_parameter_value_type.dart';
import 'enterprise_crm_frontends_eventbus_proto_workflow_parameter_entry_data_type.dart';
import 'enterprise_crm_frontends_eventbus_proto_workflow_parameter_entry_in_out_type.dart';

class const EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntry({
  /// Metadata information about the parameters.
  final pulumi.Input<EnterpriseCrmEventbusProtoAttributes?>? attributes,

  /// Child parameters nested within this parameter. This field only applies to protobuf parameters
  final pulumi.Input<
    List<EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntry>?
  >?
  children,

  /// The data type of the parameter.
  final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntryDataType?
  >?
  dataType,

  /// Default values for the defined keys. Each value can either be string, int, double or any proto message or a serialized object.
  final pulumi.Input<EnterpriseCrmFrontendsEventbusProtoParameterValueType?>?
  defaultValue,

  /// Optional. The description about the parameter
  final pulumi.Input<String?>? description,

  /// Specifies the input/output type for the parameter.
  final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntryInOutType?
  >?
  inOutType,

  /// Whether this parameter is a transient parameter.
  final pulumi.Input<bool?>? isTransient,

  /// This schema will be used to validate runtime JSON-typed values of this parameter.
  final pulumi.Input<String?>? jsonSchema,

  /// Key is used to retrieve the corresponding parameter value. This should be unique for a given fired event. These parameters must be predefined in the workflow definition.
  final pulumi.Input<String?>? key,

  /// The name (without prefix) to be displayed in the UI for this parameter. E.g. if the key is "foo.bar.myName", then the name would be "myName".
  final pulumi.Input<String?>? name,

  /// The identifier of the node (TaskConfig/TriggerConfig) this parameter was produced by, if it is a transient param or a copy of an input param.
  final pulumi.Input<EnterpriseCrmEventbusProtoNodeIdentifier?>? producedBy,
  final pulumi.Input<String?>? producer,

  /// The name of the protobuf type if the parameter has a protobuf data type.
  final pulumi.Input<String?>? protoDefName,

  /// If the data type is of type proto or proto array, this field needs to be populated with the fully qualified proto name. This message, for example, would be "enterprise.crm.frontends.eventbus.proto.WorkflowParameterEntry".
  final pulumi.Input<String?>? protoDefPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoAttributes,
            Map<String, dynamic>
          >(attributes, (value) => value.toMap()),
      'children':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntry>,
            List<Map<String, dynamic>>
          >(
            children,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataType':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntryDataType,
            String
          >(dataType, (value) => value.wireValue),
      'defaultValue':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoParameterValueType,
            Map<String, dynamic>
          >(defaultValue, (value) => value.toMap()),
      'description': ?description,
      'inOutType':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntryInOutType,
            String
          >(inOutType, (value) => value.wireValue),
      'isTransient': ?isTransient,
      'jsonSchema': ?jsonSchema,
      'key': ?key,
      'name': ?name,
      'producedBy':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoNodeIdentifier,
            Map<String, dynamic>
          >(producedBy, (value) => value.toMap()),
      'producer': ?producer,
      'protoDefName': ?protoDefName,
      'protoDefPath': ?protoDefPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalObjectInput(
        map['attributes'],
        EnterpriseCrmEventbusProtoAttributes.fromMap,
      ),
      children: pulumi.decodeOptionalInput(
        map['children'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntry.fromMap,
        ),
      ),
      dataType: pulumi.decodeEnumOptionalInput(
        map['dataType'],
        EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntryDataType
            .fromValue,
      ),
      defaultValue: pulumi.decodeOptionalObjectInput(
        map['defaultValue'],
        EnterpriseCrmFrontendsEventbusProtoParameterValueType.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      inOutType: pulumi.decodeEnumOptionalInput(
        map['inOutType'],
        EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntryInOutType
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      producedBy: pulumi.decodeOptionalObjectInput(
        map['producedBy'],
        EnterpriseCrmEventbusProtoNodeIdentifier.fromMap,
      ),
      producer: pulumi.decodeOptionalInput(
        map['producer'],
        pulumi.decodeString,
      ),
      protoDefName: pulumi.decodeOptionalInput(
        map['protoDefName'],
        pulumi.decodeString,
      ),
      protoDefPath: pulumi.decodeOptionalInput(
        map['protoDefPath'],
        pulumi.decodeString,
      ),
    );
  }
}
