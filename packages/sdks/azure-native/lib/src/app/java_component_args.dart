// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_java_component_args_doc}
/// The set of arguments for JavaComponent.
/// {@endtemplate}
/// {@macro pulumi_app_java_component_args_doc}
class const JavaComponentArgs({
  /// Name of the Managed Environment.
  required final pulumi.Input<String> environmentName,

  /// Name of the Java Component.
  final pulumi.Input<String?>? name,

  /// Java Component resource specific properties
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentName': environmentName,
      'name': ?name,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
