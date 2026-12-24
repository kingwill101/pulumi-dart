// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkManagedServiceKmsAccess({
  /// Domain name for which the DNS queries are forwarded.
  required final pulumi.Input<String> domainName,

  /// List of IPv4 addresses for the Amazon STS access.
  required final pulumi.Input<List<String>> ipv4Addresses,

  /// Endpoint policy for KMS access from the ODB network.
  required final pulumi.Input<String> kmsPolicyDocument,

  /// Status of the Zero-ETL access.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'ipv4Addresses': ipv4Addresses,
      'kmsPolicyDocument': kmsPolicyDocument,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      ipv4Addresses: pulumi.decodeInput(
        map['ipv4Addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kmsPolicyDocument: pulumi.decodeInput(
        map['kmsPolicyDocument'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
