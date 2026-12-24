// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_acl_entry_response.dart';

/// IP Management configuration.
class const SqlIpConfigResponse({
  /// Optional. The name of the allocated IP address range for the private IP Cloud SQL instance. This name refers to an already allocated IP range address. If set, the instance IP address will be created in the allocated range. Note that this IP address range can't be modified after the instance is created. If you change the VPC when configuring connectivity settings for the migration job, this field is not relevant.
  required final pulumi.Input<String> allocatedIpRange,

  /// The list of external networks that are allowed to connect to the instance using the IP. See https://en.wikipedia.org/wiki/CIDR_notation#CIDR_notation, also known as 'slash' notation (e.g. `192.168.100.0/24`).
  required final pulumi.Input<List<SqlAclEntryResponse>> authorizedNetworks,

  /// Whether the instance should be assigned an IPv4 address or not.
  required final pulumi.Input<bool> enableIpv4,

  /// The resource link for the VPC network from which the Cloud SQL instance is accessible for private IP. For example, `projects/myProject/global/networks/default`. This setting can be updated, but it cannot be removed after it is set.
  required final pulumi.Input<String> privateNetwork,

  /// Whether SSL connections over IP should be enforced or not.
  required final pulumi.Input<bool> requireSsl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedIpRange': allocatedIpRange,
      'authorizedNetworks':
          pulumi.Input.mapInputValue<
            List<SqlAclEntryResponse>,
            List<Map<String, dynamic>>
          >(
            authorizedNetworks,
            (value) =>
                pulumi.Input.encodeList<
                  SqlAclEntryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableIpv4': enableIpv4,
      'privateNetwork': privateNetwork,
      'requireSsl': requireSsl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedIpRange: pulumi.decodeInput(
        map['allocatedIpRange'],
        pulumi.decodeString,
      ),
      authorizedNetworks: pulumi.decodeInput(
        map['authorizedNetworks'],
        (value) => pulumi.decodeObjectList(value, SqlAclEntryResponse.fromMap),
      ),
      enableIpv4: pulumi.decodeInput(map['enableIpv4'], pulumi.decodeBool),
      privateNetwork: pulumi.decodeInput(
        map['privateNetwork'],
        pulumi.decodeString,
      ),
      requireSsl: pulumi.decodeInput(map['requireSsl'], pulumi.decodeBool),
    );
  }
}
