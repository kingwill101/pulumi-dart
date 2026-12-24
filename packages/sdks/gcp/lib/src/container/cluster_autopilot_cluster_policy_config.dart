// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterAutopilotClusterPolicyConfig({
  /// Whether to block non autopilot managed node pools in the cluster.
  final pulumi.Input<bool?>? noStandardNodePools,

  /// Whether to block impersonation of system accounts in the cluster.
  final pulumi.Input<bool?>? noSystemImpersonation,

  /// Whether to block mutation of resources in system namespaces and non-namespaced system resources.
  final pulumi.Input<bool?>? noSystemMutation,

  /// Whether to block unsafe webhooks in the cluster.
  final pulumi.Input<bool?>? noUnsafeWebhooks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'noStandardNodePools': ?noStandardNodePools,
      'noSystemImpersonation': ?noSystemImpersonation,
      'noSystemMutation': ?noSystemMutation,
      'noUnsafeWebhooks': ?noUnsafeWebhooks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      noStandardNodePools: pulumi.decodeOptionalInput(
        map['noStandardNodePools'],
        pulumi.decodeBool,
      ),
      noSystemImpersonation: pulumi.decodeOptionalInput(
        map['noSystemImpersonation'],
        pulumi.decodeBool,
      ),
      noSystemMutation: pulumi.decodeOptionalInput(
        map['noSystemMutation'],
        pulumi.decodeBool,
      ),
      noUnsafeWebhooks: pulumi.decodeOptionalInput(
        map['noUnsafeWebhooks'],
        pulumi.decodeBool,
      ),
    );
  }
}
