// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'global_parameter_specification.dart';

/// {@template pulumi_datafactory_global_parameter_args_doc}
/// The set of arguments for GlobalParameter.
/// {@endtemplate}
/// {@macro pulumi_datafactory_global_parameter_args_doc}
class const GlobalParameterArgs({
  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// The global parameter name.
  final pulumi.Input<String?>? globalParameterName,

  /// Properties of the global parameter.
  required final pulumi.Input<Map<String, GlobalParameterSpecification>>
  properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'factoryName': factoryName,
      'globalParameterName': ?globalParameterName,
      'properties':
          pulumi.Input.mapInputValue<
            Map<String, GlobalParameterSpecification>,
            Map<String, Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GlobalParameterSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      globalParameterName: pulumi.decodeOptionalInput(
        map['globalParameterName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) =>
            pulumi.decodeObjectMap(value, GlobalParameterSpecification.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
