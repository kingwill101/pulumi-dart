// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_event_bus_properties.dart';
import 'enterprise_crm_eventbus_proto_event_parameters.dart';
import 'enterprise_crm_eventbus_proto_next_teardown_task.dart';

class const EnterpriseCrmEventbusProtoTeardownTaskConfig({
  /// The creator's email address.
  final pulumi.Input<String?>? creatorEmail,

  /// Unique identifier of the teardown task within this Config. We use this field as the identifier to find next teardown tasks.
  required final pulumi.Input<String> name,
  final pulumi.Input<EnterpriseCrmEventbusProtoNextTeardownTask?>?
  nextTeardownTask,

  /// The parameters the user can pass to this task.
  final pulumi.Input<EnterpriseCrmEventbusProtoEventParameters?>? parameters,
  final pulumi.Input<EnterpriseCrmEventbusProtoEventBusProperties?>? properties,

  /// Implementation class name.
  required final pulumi.Input<String> teardownTaskImplementationClassName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creatorEmail': ?creatorEmail,
      'name': name,
      'nextTeardownTask':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoNextTeardownTask,
            Map<String, dynamic>
          >(nextTeardownTask, (value) => value.toMap()),
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoEventParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoEventBusProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'teardownTaskImplementationClassName':
          teardownTaskImplementationClassName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creatorEmail: pulumi.decodeOptionalInput(
        map['creatorEmail'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nextTeardownTask: pulumi.decodeOptionalObjectInput(
        map['nextTeardownTask'],
        EnterpriseCrmEventbusProtoNextTeardownTask.fromMap,
      ),
      parameters: pulumi.decodeOptionalObjectInput(
        map['parameters'],
        EnterpriseCrmEventbusProtoEventParameters.fromMap,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        EnterpriseCrmEventbusProtoEventBusProperties.fromMap,
      ),
      teardownTaskImplementationClassName: pulumi.decodeInput(
        map['teardownTaskImplementationClassName'],
        pulumi.decodeString,
      ),
    );
  }
}
