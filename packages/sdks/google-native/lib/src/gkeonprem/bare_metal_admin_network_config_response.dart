// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_admin_island_mode_cidr_config_response.dart';

/// BareMetalAdminNetworkConfig specifies the cluster network configuration.
class const BareMetalAdminNetworkConfigResponse({
  /// Configuration for Island mode CIDR.
  required final pulumi.Input<BareMetalAdminIslandModeCidrConfigResponse>
  islandModeCidr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'islandModeCidr':
          pulumi.Input.mapInputValue<
            BareMetalAdminIslandModeCidrConfigResponse,
            Map<String, dynamic>
          >(islandModeCidr, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      islandModeCidr: pulumi.decodeObjectInput(
        map['islandModeCidr'],
        BareMetalAdminIslandModeCidrConfigResponse.fromMap,
      ),
    );
  }
}
