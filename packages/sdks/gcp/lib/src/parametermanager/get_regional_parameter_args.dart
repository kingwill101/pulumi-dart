// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_parametermanager_get_regional_parameter_get_regional_parameter_args_doc}
/// Arguments for getRegionalParameter.
/// {@endtemplate}
/// {@macro pulumi_parametermanager_get_regional_parameter_get_regional_parameter_args_doc}
class const GetRegionalParameterArgs({
  /// The location of the regional parameter. eg us-central1
  required final pulumi.Input<String> location,

  /// The name of the regional parameter.
  required final pulumi.Input<String> parameterId,

  /// The ID of the project in which the resource belongs.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'parameterId': parameterId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      parameterId: pulumi.decodeInput(map['parameterId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
