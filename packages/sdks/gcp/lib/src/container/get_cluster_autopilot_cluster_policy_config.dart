// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterAutopilotClusterPolicyConfig({
  /// If true, prevents standard node pools and requires only autopilot node pools.
  required final pulumi.Input<bool> noStandardNodePools,

  /// If true, prevents impersonation and CSRs for GKE System users.
  required final pulumi.Input<bool> noSystemImpersonation,

  /// If true, prevents creation and mutation of resources in GKE managed namespaces and cluster-scoped GKE managed resources.
  required final pulumi.Input<bool> noSystemMutation,

  /// If true, unsafe webhooks are not allowed.
  required final pulumi.Input<bool> noUnsafeWebhooks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'noStandardNodePools': noStandardNodePools,
      'noSystemImpersonation': noSystemImpersonation,
      'noSystemMutation': noSystemMutation,
      'noUnsafeWebhooks': noUnsafeWebhooks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      noStandardNodePools: pulumi.decodeInput(
        map['noStandardNodePools'],
        pulumi.decodeBool,
      ),
      noSystemImpersonation: pulumi.decodeInput(
        map['noSystemImpersonation'],
        pulumi.decodeBool,
      ),
      noSystemMutation: pulumi.decodeInput(
        map['noSystemMutation'],
        pulumi.decodeBool,
      ),
      noUnsafeWebhooks: pulumi.decodeInput(
        map['noUnsafeWebhooks'],
        pulumi.decodeBool,
      ),
    );
  }
}
