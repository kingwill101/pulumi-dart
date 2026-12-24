// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dra_model_properties.dart';

/// {@template pulumi_datareplication_dra_args_doc}
/// The set of arguments for Dra.
/// {@endtemplate}
/// {@macro pulumi_datareplication_dra_args_doc}
class const DraArgs({
  /// The fabric agent (Dra) name.
  final pulumi.Input<String?>? fabricAgentName,

  /// The fabric name.
  required final pulumi.Input<String> fabricName,

  /// Dra model properties.
  required final pulumi.Input<DraModelProperties> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricAgentName': ?fabricAgentName,
      'fabricName': fabricName,
      'properties':
          pulumi.Input.mapInputValue<DraModelProperties, Map<String, dynamic>>(
            properties,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricAgentName: pulumi.decodeOptionalInput(
        map['fabricAgentName'],
        pulumi.decodeString,
      ),
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        DraModelProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
