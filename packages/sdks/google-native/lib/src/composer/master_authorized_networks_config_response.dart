// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cidr_block_response.dart';

/// Configuration options for the master authorized networks feature. Enabled master authorized networks will disallow all external traffic to access Kubernetes master through HTTPS except traffic from the given CIDR blocks, Google Compute Engine Public IPs and Google Prod IPs.
class const MasterAuthorizedNetworksConfigResponse({
  /// Up to 50 external networks that could access Kubernetes master through HTTPS.
  required final pulumi.Input<List<CidrBlockResponse>> cidrBlocks,

  /// Whether or not master authorized networks feature is enabled.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlocks':
          pulumi.Input.mapInputValue<
            List<CidrBlockResponse>,
            List<Map<String, dynamic>>
          >(
            cidrBlocks,
            (value) =>
                pulumi.Input.encodeList<
                  CidrBlockResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlocks: pulumi.decodeInput(
        map['cidrBlocks'],
        (value) => pulumi.decodeObjectList(value, CidrBlockResponse.fromMap),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
