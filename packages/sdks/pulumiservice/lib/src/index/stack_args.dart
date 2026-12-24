// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_stack_args_doc}
/// The set of arguments for Stack.
/// {@endtemplate}
/// {@macro pulumi_index_stack_args_doc}
class const StackArgs({
  /// Optional. Flag indicating whether to delete the stack even if it still contains resources. Defaults to `false`.
  final pulumi.Input<bool?>? forceDestroy,

  /// The name of the organization.
  required final pulumi.Input<String> organizationName,

  /// The name of the project.
  required final pulumi.Input<String> projectName,

  /// The name of the stack.
  required final pulumi.Input<String> stackName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forceDestroy': ?forceDestroy,
      'organizationName': organizationName,
      'projectName': projectName,
      'stackName': stackName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      stackName: pulumi.decodeInput(map['stackName'], pulumi.decodeString),
    );
  }
}
