import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_compute_config.dart';

/// Configuration Options for EKS Auto Mode. If EKS Auto Mode is enabled, AWS will manage cluster infrastructure on your behalf.
///
/// For more information, see: https://docs.aws.amazon.com/eks/latest/userguide/automode.html
class AutoModeOptions {
  /// Compute configuration for EKS Auto Mode.
  final pulumi.Input<ClusterComputeConfig?>? computeConfig;

  /// Whether to create an IAM role for the EKS Auto Mode node group if none is provided in `computeConfig`.
  final pulumi.Input<bool?>? createNodeRole;

  /// Whether to enable EKS Auto Mode. If enabled, EKS will manage node pools, EBS volumes and Load Balancers for you.
  /// When enabled, the vpc-cni and kube-proxy will not be enabled by default because EKS Auto Mode includes pod networking capabilities.
  final pulumi.Input<bool> enabled;

  /// Creates a new [AutoModeOptions].
  /// [computeConfig] Compute configuration for EKS Auto Mode.
  /// [createNodeRole] Whether to create an IAM role for the EKS Auto Mode node group if none is provided in `computeConfig`.
  /// [enabled] Whether to enable EKS Auto Mode. If enabled, EKS will manage node pools, EBS volumes and Load Balancers for you.
  new({
    this.computeConfig,
    pulumi.Input<bool?>? createNodeRole,
    required this.enabled,
  }) : createNodeRole = createNodeRole ?? pulumi.Input.fromValue(true);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterComputeConfig,
            Map<String, dynamic>
          >(computeConfig, (value) => value.toMap()),
      'createNodeRole': ?createNodeRole,
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeConfig: pulumi.decodeOptionalObjectInput(
        map['computeConfig'],
        ClusterComputeConfig.fromMap,
      ),
      createNodeRole: pulumi.decodeOptionalInput(
        map['createNodeRole'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
