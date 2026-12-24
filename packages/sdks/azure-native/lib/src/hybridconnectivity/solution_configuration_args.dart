// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridconnectivity_solution_configuration_args_doc}
/// The set of arguments for SolutionConfiguration.
/// {@endtemplate}
/// {@macro pulumi_hybridconnectivity_solution_configuration_args_doc}
class const SolutionConfigurationArgs({
  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,

  /// Represent Solution Configuration Resource.
  final pulumi.Input<String?>? solutionConfiguration,

  /// Solution settings
  final pulumi.Input<Map<String, String>?>? solutionSettings,

  /// The type of the solution
  required final pulumi.Input<String> solutionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceUri': resourceUri,
      'solutionConfiguration': ?solutionConfiguration,
      'solutionSettings': ?solutionSettings,
      'solutionType': solutionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      solutionConfiguration: pulumi.decodeOptionalInput(
        map['solutionConfiguration'],
        pulumi.decodeString,
      ),
      solutionSettings: pulumi.decodeOptionalInput(
        map['solutionSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      solutionType: pulumi.decodeInput(
        map['solutionType'],
        pulumi.decodeString,
      ),
    );
  }
}
