// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Image Cleaner removes unused images from nodes, freeing up disk space and helping to reduce attack surface area. Here are settings for the security profile.
class const ManagedClusterSecurityProfileImageCleanerResponse({
  /// Whether to enable Image Cleaner on AKS cluster.
  final pulumi.Input<bool?>? enabled,

  /// Image Cleaner scanning interval in hours.
  final pulumi.Input<int?>? intervalHours,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'intervalHours': ?intervalHours,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      intervalHours: pulumi.decodeOptionalInput(
        map['intervalHours'],
        pulumi.decodeInt,
      ),
    );
  }
}
