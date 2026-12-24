import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_cluster_get_kubeconfig_args_doc}
/// Arguments for Cluster.getKubeconfig.
/// {@endtemplate}
/// {@macro pulumi_index_cluster_get_kubeconfig_args_doc}
class const ClusterGetKubeconfigArgs({
  /// AWS credential profile name to always use instead of the default AWS credential provider chain.
  ///
  /// The profile is passed to kubeconfig as an authentication environment setting.
  final pulumi.Input<String?>? profileName,

  /// Role ARN to assume instead of the default AWS credential provider chain.
  ///
  /// The role is passed to kubeconfig as an authentication exec argument.
  final pulumi.Input<String?>? roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'profileName': ?profileName, 'roleArn': ?roleArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profileName: pulumi.decodeOptionalInput(
        map['profileName'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
