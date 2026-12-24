// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_parametermanager_get_parameter_get_parameter_args_doc}
/// Arguments for getParameter.
/// {@endtemplate}
/// {@macro pulumi_parametermanager_get_parameter_get_parameter_args_doc}
class const GetParameterArgs({
  /// The name of the parameter.
  required final pulumi.Input<String> parameterId,

  /// The ID of the project in which the resource belongs.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parameterId': parameterId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameterId: pulumi.decodeInput(map['parameterId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
