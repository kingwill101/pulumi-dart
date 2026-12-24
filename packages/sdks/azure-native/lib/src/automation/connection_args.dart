// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_type_association_property.dart';

/// {@template pulumi_automation_connection_args_doc}
/// The set of arguments for Connection.
/// {@endtemplate}
/// {@macro pulumi_automation_connection_args_doc}
class const ConnectionArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// The name of connection.
  final pulumi.Input<String?>? connectionName,

  /// Gets or sets the connectionType of the connection.
  required final pulumi.Input<ConnectionTypeAssociationProperty> connectionType,

  /// Gets or sets the description of the connection.
  final pulumi.Input<String?>? description,

  /// Gets or sets the field definition properties of the connection.
  final pulumi.Input<Map<String, String>?>? fieldDefinitionValues,

  /// Gets or sets the name of the connection.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'connectionName': ?connectionName,
      'connectionType':
          pulumi.Input.mapInputValue<
            ConnectionTypeAssociationProperty,
            Map<String, dynamic>
          >(connectionType, (value) => value.toMap()),
      'description': ?description,
      'fieldDefinitionValues': ?fieldDefinitionValues,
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
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      connectionType: pulumi.decodeObjectInput(
        map['connectionType'],
        ConnectionTypeAssociationProperty.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fieldDefinitionValues: pulumi.decodeOptionalInput(
        map['fieldDefinitionValues'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
