// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains configurations for Dataplane V2, which is optimized dataplane for Kubernetes networking. For more information, see: https://cloud.google.com/kubernetes-engine/docs/concepts/dataplane-v2
class const VmwareDataplaneV2ConfigResponse({
  /// Enable advanced networking which requires dataplane_v2_enabled to be set true.
  required final pulumi.Input<bool> advancedNetworking,

  /// Enables Dataplane V2.
  required final pulumi.Input<bool> dataplaneV2Enabled,

  /// Enable Dataplane V2 for clusters with Windows nodes.
  required final pulumi.Input<bool> windowsDataplaneV2Enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedNetworking': advancedNetworking,
      'dataplaneV2Enabled': dataplaneV2Enabled,
      'windowsDataplaneV2Enabled': windowsDataplaneV2Enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedNetworking: pulumi.decodeInput(
        map['advancedNetworking'],
        pulumi.decodeBool,
      ),
      dataplaneV2Enabled: pulumi.decodeInput(
        map['dataplaneV2Enabled'],
        pulumi.decodeBool,
      ),
      windowsDataplaneV2Enabled: pulumi.decodeInput(
        map['windowsDataplaneV2Enabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
