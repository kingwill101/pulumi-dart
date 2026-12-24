// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomaticClusterPrivateCluster({
  /// The ID of the Private DNS Zone which should be used for this Kubernetes Cluster. Possible values are `System`, `None` or the ID of a Private DNS Zone. Defaults to `System`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? privateDnsZoneId,

  /// Provisions a Public FQDN for the private cluster. Defaults to `false`.
  final pulumi.Input<bool?>? publicFullyQualifiedDomainNameEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateDnsZoneId': ?privateDnsZoneId,
      'publicFullyQualifiedDomainNameEnabled':
          ?publicFullyQualifiedDomainNameEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateDnsZoneId: pulumi.decodeOptionalInput(
        map['privateDnsZoneId'],
        pulumi.decodeString,
      ),
      publicFullyQualifiedDomainNameEnabled: pulumi.decodeOptionalInput(
        map['publicFullyQualifiedDomainNameEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
