// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_admin_island_mode_cidr_config.dart';

/// BareMetalAdminNetworkConfig specifies the cluster network configuration.
class const BareMetalAdminNetworkConfig({
  /// Configuration for Island mode CIDR.
  final pulumi.Input<BareMetalAdminIslandModeCidrConfig?>? islandModeCidr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'islandModeCidr':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalAdminIslandModeCidrConfig,
            Map<String, dynamic>
          >(islandModeCidr, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      islandModeCidr: pulumi.decodeOptionalObjectInput(
        map['islandModeCidr'],
        BareMetalAdminIslandModeCidrConfig.fromMap,
      ),
    );
  }
}
