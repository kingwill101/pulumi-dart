// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_attributes_response.dart';
import 'enterprise_crm_eventbus_proto_node_identifier_response.dart';
import 'enterprise_crm_frontends_eventbus_proto_parameter_value_type_response.dart';

class const EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntryResponse({
  /// Metadata information about the parameters.
  required final pulumi.Input<EnterpriseCrmEventbusProtoAttributesResponse>
  attributes,

  /// Child parameters nested within this parameter. This field only applies to protobuf parameters
  required final pulumi.Input<
    List<EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntryResponse>
  >
  children,

  /// The data type of the parameter.
  required final pulumi.Input<String> dataType,

  /// Default values for the defined keys. Each value can either be string, int, double or any proto message or a serialized object.
  required final pulumi.Input<
    EnterpriseCrmFrontendsEventbusProtoParameterValueTypeResponse
  >
  defaultValue,

  /// Optional. The description about the parameter
  required final pulumi.Input<String> description,

  /// Specifies the input/output type for the parameter.
  required final pulumi.Input<String> inOutType,

  /// Whether this parameter is a transient parameter.
  required final pulumi.Input<bool> isTransient,

  /// This schema will be used to validate runtime JSON-typed values of this parameter.
  required final pulumi.Input<String> jsonSchema,

  /// Key is used to retrieve the corresponding parameter value. This should be unique for a given fired event. These parameters must be predefined in the workflow definition.
  required final pulumi.Input<String> key,

  /// The name (without prefix) to be displayed in the UI for this parameter. E.g. if the key is "foo.bar.myName", then the name would be "myName".
  required final pulumi.Input<String> name,

  /// The identifier of the node (TaskConfig/TriggerConfig) this parameter was produced by, if it is a transient param or a copy of an input param.
  required final pulumi.Input<EnterpriseCrmEventbusProtoNodeIdentifierResponse>
  producedBy,
  required final pulumi.Input<String> producer,

  /// The name of the protobuf type if the parameter has a protobuf data type.
  required final pulumi.Input<String> protoDefName,

  /// If the data type is of type proto or proto array, this field needs to be populated with the fully qualified proto name. This message, for example, would be "enterprise.crm.frontends.eventbus.proto.WorkflowParameterEntry".
  required final pulumi.Input<String> protoDefPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoAttributesResponse,
            Map<String, dynamic>
          >(attributes, (value) => value.toMap()),
      'children':
          pulumi.Input.mapInputValue<
            List<
              EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntryResponse
            >,
            List<Map<String, dynamic>>
          >(
            children,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataType': dataType,
      'defaultValue':
          pulumi.Input.mapInputValue<
            EnterpriseCrmFrontendsEventbusProtoParameterValueTypeResponse,
            Map<String, dynamic>
          >(defaultValue, (value) => value.toMap()),
      'description': description,
      'inOutType': inOutType,
      'isTransient': isTransient,
      'jsonSchema': jsonSchema,
      'key': key,
      'name': name,
      'producedBy':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoNodeIdentifierResponse,
            Map<String, dynamic>
          >(producedBy, (value) => value.toMap()),
      'producer': producer,
      'protoDefName': protoDefName,
      'protoDefPath': protoDefPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeObjectInput(
        map['attributes'],
        EnterpriseCrmEventbusProtoAttributesResponse.fromMap,
      ),
      children: pulumi.decodeInput(
        map['children'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntryResponse
              .fromMap,
        ),
      ),
      dataType: pulumi.decodeInput(map['dataType'], pulumi.decodeString),
      defaultValue: pulumi.decodeObjectInput(
        map['defaultValue'],
        EnterpriseCrmFrontendsEventbusProtoParameterValueTypeResponse.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      inOutType: pulumi.decodeInput(map['inOutType'], pulumi.decodeString),
      isTransient: pulumi.decodeInput(map['isTransient'], pulumi.decodeBool),
      jsonSchema: pulumi.decodeInput(map['jsonSchema'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      producedBy: pulumi.decodeObjectInput(
        map['producedBy'],
        EnterpriseCrmEventbusProtoNodeIdentifierResponse.fromMap,
      ),
      producer: pulumi.decodeInput(map['producer'], pulumi.decodeString),
      protoDefName: pulumi.decodeInput(
        map['protoDefName'],
        pulumi.decodeString,
      ),
      protoDefPath: pulumi.decodeInput(
        map['protoDefPath'],
        pulumi.decodeString,
      ),
    );
  }
}
