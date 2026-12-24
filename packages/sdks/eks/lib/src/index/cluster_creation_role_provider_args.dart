import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_cluster_creation_role_provider_args_doc}
/// The set of arguments for ClusterCreationRoleProvider.
/// {@endtemplate}
/// {@macro pulumi_index_cluster_creation_role_provider_args_doc}
class const ClusterCreationRoleProviderArgs({
  final pulumi.Input<String?>? profile,
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'profile': ?profile, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profile: pulumi.decodeOptionalInput(map['profile'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
