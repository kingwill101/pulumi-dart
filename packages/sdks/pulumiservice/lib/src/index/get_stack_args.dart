// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_stack_args_doc}
/// Arguments for getStack.
/// {@endtemplate}
/// {@macro pulumi_index_get_stack_args_doc}
class const GetStackArgs({
  /// The Pulumi Cloud organization name.
  required final pulumi.Input<String> organizationName,

  /// The project name.
  required final pulumi.Input<String> projectName,

  /// The stack name.
  required final pulumi.Input<String> stackName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationName': organizationName,
      'projectName': projectName,
      'stackName': stackName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      stackName: pulumi.decodeInput(map['stackName'], pulumi.decodeString),
    );
  }
}
