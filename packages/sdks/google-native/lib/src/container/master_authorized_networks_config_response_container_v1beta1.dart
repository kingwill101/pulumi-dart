// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cidr_block_response_container_v1beta1.dart';

/// Configuration options for the master authorized networks feature. Enabled master authorized networks will disallow all external traffic to access Kubernetes master through HTTPS except traffic from the given CIDR blocks, Google Compute Engine Public IPs and Google Prod IPs.
class const MasterAuthorizedNetworksConfigResponseContainerV1beta1({
  /// cidr_blocks define up to 10 external networks that could access Kubernetes master through HTTPS.
  required final pulumi.Input<List<CidrBlockResponseContainerV1beta1>>
  cidrBlocks,

  /// Whether or not master authorized networks is enabled.
  required final pulumi.Input<bool> enabled,

  /// Whether master is accessbile via Google Compute Engine Public IP addresses.
  required final pulumi.Input<bool> gcpPublicCidrsAccessEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlocks':
          pulumi.Input.mapInputValue<
            List<CidrBlockResponseContainerV1beta1>,
            List<Map<String, dynamic>>
          >(
            cidrBlocks,
            (value) =>
                pulumi.Input.encodeList<
                  CidrBlockResponseContainerV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
      'gcpPublicCidrsAccessEnabled': gcpPublicCidrsAccessEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlocks: pulumi.decodeInput(
        map['cidrBlocks'],
        (value) => pulumi.decodeObjectList(
          value,
          CidrBlockResponseContainerV1beta1.fromMap,
        ),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      gcpPublicCidrsAccessEnabled: pulumi.decodeInput(
        map['gcpPublicCidrsAccessEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
