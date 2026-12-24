// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ClusterProfile represents a cluster profile.
class const ClusterProfileResponse({
  /// The domain for the cluster.
  final pulumi.Input<String?>? domain,

  /// If FIPS validated crypto modules are used
  final pulumi.Input<String?>? fipsValidatedModules,

  /// The pull secret for the cluster.
  final pulumi.Input<String?>? pullSecret,

  /// The ID of the cluster resource group.
  final pulumi.Input<String?>? resourceGroupId,

  /// The version of the cluster.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': ?domain,
      'fipsValidatedModules': ?fipsValidatedModules,
      'pullSecret': ?pullSecret,
      'resourceGroupId': ?resourceGroupId,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      fipsValidatedModules: pulumi.decodeOptionalInput(
        map['fipsValidatedModules'],
        pulumi.decodeString,
      ),
      pullSecret: pulumi.decodeOptionalInput(
        map['pullSecret'],
        pulumi.decodeString,
      ),
      resourceGroupId: pulumi.decodeOptionalInput(
        map['resourceGroupId'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
