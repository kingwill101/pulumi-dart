// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOriginCloudRegionsResult({
  /// The origin IP address (IPv4 or IPv6). Normalized to canonical form (RFC 5952 for IPv6).
  required final pulumi.Input<String> id,

  /// Time this mapping was last modified.
  required final pulumi.Input<String> modifiedOn,

  /// The origin IP address (IPv4 or IPv6). Normalized to canonical form (RFC 5952 for IPv6).
  required final pulumi.Input<String> originIp,

  /// Cloud vendor region identifier.
  required final pulumi.Input<String> region,

  /// Cloud vendor hosting the origin.
  /// Available values: "aws", "azure", "gcp", "oci".
  required final pulumi.Input<String> vendor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'modifiedOn': modifiedOn,
      'originIp': originIp,
      'region': region,
      'vendor': vendor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      originIp: pulumi.decodeInput(map['originIp'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      vendor: pulumi.decodeInput(map['vendor'], pulumi.decodeString),
    );
  }
}
