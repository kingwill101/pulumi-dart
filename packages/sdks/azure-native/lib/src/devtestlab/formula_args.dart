// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'formula_properties_from_vm.dart';
import 'lab_virtual_machine_creation_parameter.dart';

/// {@template pulumi_devtestlab_formula_args_doc}
/// The set of arguments for Formula.
/// {@endtemplate}
/// {@macro pulumi_devtestlab_formula_args_doc}
class const FormulaArgs({
  /// The description of the formula.
  final pulumi.Input<String?>? description,

  /// The content of the formula.
  final pulumi.Input<LabVirtualMachineCreationParameter?>? formulaContent,

  /// The name of the lab.
  required final pulumi.Input<String> labName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the formula.
  final pulumi.Input<String?>? name,

  /// The OS type of the formula.
  final pulumi.Input<String?>? osType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Information about a VM from which a formula is to be created.
  final pulumi.Input<FormulaPropertiesFromVm?>? vm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'formulaContent':
          ?pulumi.Input.mapOptionalInputValue<
            LabVirtualMachineCreationParameter,
            Map<String, dynamic>
          >(formulaContent, (value) => value.toMap()),
      'labName': labName,
      'location': ?location,
      'name': ?name,
      'osType': ?osType,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vm':
          ?pulumi.Input.mapOptionalInputValue<
            FormulaPropertiesFromVm,
            Map<String, dynamic>
          >(vm, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      formulaContent: pulumi.decodeOptionalObjectInput(
        map['formulaContent'],
        LabVirtualMachineCreationParameter.fromMap,
      ),
      labName: pulumi.decodeInput(map['labName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vm: pulumi.decodeOptionalObjectInput(
        map['vm'],
        FormulaPropertiesFromVm.fromMap,
      ),
    );
  }
}
