// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// BareMetalAdminIslandModeCidrConfig specifies the cluster CIDR configuration while running in island mode.
class const BareMetalAdminIslandModeCidrConfigResponse({
  /// All pods in the cluster are assigned an RFC1918 IPv4 address from these ranges. This field cannot be changed after creation.
  required final pulumi.Input<List<String>> podAddressCidrBlocks,

  /// All services in the cluster are assigned an RFC1918 IPv4 address from these ranges. This field cannot be changed after creation.
  required final pulumi.Input<List<String>> serviceAddressCidrBlocks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'podAddressCidrBlocks': podAddressCidrBlocks,
      'serviceAddressCidrBlocks': serviceAddressCidrBlocks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      podAddressCidrBlocks: pulumi.decodeInput(
        map['podAddressCidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceAddressCidrBlocks: pulumi.decodeInput(
        map['serviceAddressCidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
