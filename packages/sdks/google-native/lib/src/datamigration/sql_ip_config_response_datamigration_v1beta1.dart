// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_acl_entry_response_datamigration_v1beta1.dart';

/// IP Management configuration.
class const SqlIpConfigResponseDatamigrationV1beta1({
  /// The list of external networks that are allowed to connect to the instance using the IP. See https://en.wikipedia.org/wiki/CIDR_notation#CIDR_notation, also known as 'slash' notation (e.g. `192.168.100.0/24`).
  required final pulumi.Input<List<SqlAclEntryResponseDatamigrationV1beta1>>
  authorizedNetworks,

  /// Whether the instance is assigned a public IP address or not.
  required final pulumi.Input<bool> enableIpv4,

  /// The resource link for the VPC network from which the Cloud SQL instance is accessible for private IP. For example, `/projects/myProject/global/networks/default`. This setting can be updated, but it cannot be removed after it is set.
  required final pulumi.Input<String> privateNetwork,

  /// Whether SSL connections over IP should be enforced or not.
  required final pulumi.Input<bool> requireSsl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizedNetworks':
          pulumi.Input.mapInputValue<
            List<SqlAclEntryResponseDatamigrationV1beta1>,
            List<Map<String, dynamic>>
          >(
            authorizedNetworks,
            (value) =>
                pulumi.Input.encodeList<
                  SqlAclEntryResponseDatamigrationV1beta1,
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
      authorizedNetworks: pulumi.decodeInput(
        map['authorizedNetworks'],
        (value) => pulumi.decodeObjectList(
          value,
          SqlAclEntryResponseDatamigrationV1beta1.fromMap,
        ),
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
