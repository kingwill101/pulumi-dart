// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_parametermanager_get_regional_parameters_get_regional_parameters_args_doc}
/// Arguments for getRegionalParameters.
/// {@endtemplate}
/// {@macro pulumi_parametermanager_get_regional_parameters_get_regional_parameters_args_doc}
class const GetRegionalParametersArgs({
  /// Filter string, adhering to the rules in List-operation filtering. List only parameters matching the filter. If filter is empty, all regional parameters are listed.
  final pulumi.Input<String?>? filter,

  /// The location of regional parameter.
  required final pulumi.Input<String> location,

  /// The ID of the project.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
