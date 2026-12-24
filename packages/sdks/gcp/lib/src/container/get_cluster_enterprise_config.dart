// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterEnterpriseConfig({
  /// Indicates the effective cluster tier. Available options include STANDARD and ENTERPRISE.
  required final pulumi.Input<String> clusterTier,

  /// Indicates the desired cluster tier. Available options include STANDARD and ENTERPRISE.
  required final pulumi.Input<String> desiredTier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterTier': clusterTier,
      'desiredTier': desiredTier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterTier: pulumi.decodeInput(map['clusterTier'], pulumi.decodeString),
      desiredTier: pulumi.decodeInput(map['desiredTier'], pulumi.decodeString),
    );
  }
}
