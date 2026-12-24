// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_frontends_eventbus_proto_workflow_parameter_entry_response.dart';

/// LINT.IfChange This is the frontend version of WorkflowParameters. It's exactly like the backend version except that instead of flattening protobuf parameters and treating every field and subfield of a protobuf parameter as a separate parameter, the fields/subfields of a protobuf parameter will be nested as "children" (see 'children' field below) parameters of the parent parameter. Please refer to enterprise/crm/eventbus/proto/workflow_parameters.proto for more information about WorkflowParameters.
class const EnterpriseCrmFrontendsEventbusProtoWorkflowParametersResponse({
  /// Parameters are a part of Event and can be used to communiticate between different tasks that are part of the same workflow execution.
  required final pulumi.Input<
    List<EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntryResponse>
  >
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          pulumi.Input.mapInputValue<
            List<
              EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntryResponse
            >,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmFrontendsEventbusProtoWorkflowParameterEntryResponse
              .fromMap,
        ),
      ),
    );
  }
}
