// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_type_field.dart';

/// {@template pulumi_automation_connection_type_connection_type_args_doc}
/// The set of arguments for ConnectionType.
/// {@endtemplate}
/// {@macro pulumi_automation_connection_type_connection_type_args_doc}
class const ConnectionTypeArgs({
  /// The name of the automation account in which the Connection is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> automationAccountName,

  /// One or more `field` blocks as defined below. Changing this forces a new Automation to be created.
  required final pulumi.Input<List<ConnectionTypeField>> fields,

  /// Whether the connection type is global. Changing this forces a new Automation to be created.
  final pulumi.Input<bool?>? isGlobal,

  /// The name which should be used for this Automation Connection Type. Changing this forces a new Automation to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Automation should exist. Changing this forces a new Automation to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'fields':
          pulumi.Input.mapInputValue<
            List<ConnectionTypeField>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionTypeField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isGlobal': ?isGlobal,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      fields: pulumi.decodeInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(value, ConnectionTypeField.fromMap),
      ),
      isGlobal: pulumi.decodeOptionalInput(map['isGlobal'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
