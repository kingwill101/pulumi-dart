// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config.dart';

/// {@template pulumi_apigeeregistry_v1_instance_args_doc}
/// The set of arguments for Instance.
/// {@endtemplate}
/// {@macro pulumi_apigeeregistry_v1_instance_args_doc}
class const InstanceArgs({
  /// Config of the Instance.
  required final pulumi.Input<Config> config,

  /// Required. Identifier to assign to the Instance. Must be unique within scope of the parent resource.
  required final pulumi.Input<String> instanceId,
  final pulumi.Input<String?>? location,

  /// Format: `projects/*/locations/*/instance`. Currently only `locations/global` is supported.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config': pulumi.Input.mapInputValue<Config, Map<String, dynamic>>(
        config,
        (value) => value.toMap(),
      ),
      'instanceId': instanceId,
      'location': ?location,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(map['config'], Config.fromMap),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
