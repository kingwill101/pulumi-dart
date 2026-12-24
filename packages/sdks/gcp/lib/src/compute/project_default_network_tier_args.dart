// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_project_default_network_tier_project_default_network_tier_args_doc}
/// The set of arguments for ProjectDefaultNetworkTier.
/// {@endtemplate}
/// {@macro pulumi_compute_project_default_network_tier_project_default_network_tier_args_doc}
class const ProjectDefaultNetworkTierArgs({
  /// The default network tier to be configured for the project.
  /// This field can take the following values: `PREMIUM` or `STANDARD`.
  ///
  /// - - -
  required final pulumi.Input<String> networkTier,

  /// The ID of the project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'networkTier': networkTier, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkTier: pulumi.decodeInput(map['networkTier'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
