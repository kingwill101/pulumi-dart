// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_definition.dart';

/// {@template pulumi_automation_connection_type_args_doc}
/// The set of arguments for ConnectionType.
/// {@endtemplate}
/// {@macro pulumi_automation_connection_type_args_doc}
class const ConnectionTypeArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// The name of connection type.
  final pulumi.Input<String?>? connectionTypeName,

  /// Gets or sets the field definitions of the connection type.
  required final pulumi.Input<Map<String, FieldDefinition>> fieldDefinitions,

  /// Gets or sets a Boolean value to indicate if the connection type is global.
  final pulumi.Input<bool?>? isGlobal,

  /// Gets or sets the name of the connection type.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'connectionTypeName': ?connectionTypeName,
      'fieldDefinitions':
          pulumi.Input.mapInputValue<
            Map<String, FieldDefinition>,
            Map<String, Map<String, dynamic>>
          >(
            fieldDefinitions,
            (value) =>
                pulumi.Input.encodeMapValues<
                  FieldDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isGlobal': ?isGlobal,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      connectionTypeName: pulumi.decodeOptionalInput(
        map['connectionTypeName'],
        pulumi.decodeString,
      ),
      fieldDefinitions: pulumi.decodeInput(
        map['fieldDefinitions'],
        (value) => pulumi.decodeObjectMap(value, FieldDefinition.fromMap),
      ),
      isGlobal: pulumi.decodeOptionalInput(map['isGlobal'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
