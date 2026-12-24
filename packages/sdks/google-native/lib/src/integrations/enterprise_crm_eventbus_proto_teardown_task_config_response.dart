// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_event_bus_properties_response.dart';
import 'enterprise_crm_eventbus_proto_event_parameters_response.dart';
import 'enterprise_crm_eventbus_proto_next_teardown_task_response.dart';

class const EnterpriseCrmEventbusProtoTeardownTaskConfigResponse({
  /// The creator's email address.
  required final pulumi.Input<String> creatorEmail,

  /// Unique identifier of the teardown task within this Config. We use this field as the identifier to find next teardown tasks.
  required final pulumi.Input<String> name,
  required final pulumi.Input<
    EnterpriseCrmEventbusProtoNextTeardownTaskResponse
  >
  nextTeardownTask,

  /// The parameters the user can pass to this task.
  required final pulumi.Input<EnterpriseCrmEventbusProtoEventParametersResponse>
  parameters,
  required final pulumi.Input<
    EnterpriseCrmEventbusProtoEventBusPropertiesResponse
  >
  properties,

  /// Implementation class name.
  required final pulumi.Input<String> teardownTaskImplementationClassName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creatorEmail': creatorEmail,
      'name': name,
      'nextTeardownTask':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoNextTeardownTaskResponse,
            Map<String, dynamic>
          >(nextTeardownTask, (value) => value.toMap()),
      'parameters':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoEventParametersResponse,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'properties':
          pulumi.Input.mapInputValue<
            EnterpriseCrmEventbusProtoEventBusPropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'teardownTaskImplementationClassName':
          teardownTaskImplementationClassName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creatorEmail: pulumi.decodeInput(
        map['creatorEmail'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nextTeardownTask: pulumi.decodeObjectInput(
        map['nextTeardownTask'],
        EnterpriseCrmEventbusProtoNextTeardownTaskResponse.fromMap,
      ),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        EnterpriseCrmEventbusProtoEventParametersResponse.fromMap,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        EnterpriseCrmEventbusProtoEventBusPropertiesResponse.fromMap,
      ),
      teardownTaskImplementationClassName: pulumi.decodeInput(
        map['teardownTaskImplementationClassName'],
        pulumi.decodeString,
      ),
    );
  }
}
