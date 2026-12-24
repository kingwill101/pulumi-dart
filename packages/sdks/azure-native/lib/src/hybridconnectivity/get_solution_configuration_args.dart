// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridconnectivity_get_solution_configuration_args_doc}
/// Arguments for getSolutionConfiguration.
/// {@endtemplate}
/// {@macro pulumi_hybridconnectivity_get_solution_configuration_args_doc}
class const GetSolutionConfigurationArgs({
  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,

  /// Represent Solution Configuration Resource.
  required final pulumi.Input<String> solutionConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceUri': resourceUri,
      'solutionConfiguration': solutionConfiguration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      solutionConfiguration: pulumi.decodeInput(
        map['solutionConfiguration'],
        pulumi.decodeString,
      ),
    );
  }
}
