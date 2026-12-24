// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_stacks_stack_args_doc}
/// The set of arguments for Stack.
/// {@endtemplate}
/// {@macro pulumi_api_stacks_stack_args_doc}
class const StackArgs({
  /// The configuration for the new stack.
  final pulumi.Input<dynamic>? config,

  /// Whether the service should create an ESC environment that the stack manages.
  final pulumi.Input<bool?>? createManagedEnvironment,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The project name
  required final pulumi.Input<String> projectName,

  /// The name of the stack being created.
  required final pulumi.Input<String> stackName,

  /// An optional state to initialize the stack with.
  final pulumi.Input<dynamic>? state,

  /// An optional set of tags to apply to the stack.
  final pulumi.Input<Map<String, dynamic>?>? tags,

  /// An optional set of teams to assign to the stack.
  final pulumi.Input<List<String>?>? teams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config': ?config,
      'createManagedEnvironment': ?createManagedEnvironment,
      'orgName': orgName,
      'projectName': projectName,
      'stackName': stackName,
      'state': ?state,
      'tags': ?tags,
      'teams': ?teams,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalInput(map['config'], (value) => value),
      createManagedEnvironment: pulumi.decodeOptionalInput(
        map['createManagedEnvironment'],
        pulumi.decodeBool,
      ),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      stackName: pulumi.decodeInput(map['stackName'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      teams: pulumi.decodeOptionalInput(
        map['teams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
