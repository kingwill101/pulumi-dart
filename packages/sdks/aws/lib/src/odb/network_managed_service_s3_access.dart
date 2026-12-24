// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkManagedServiceS3Access({
  /// Domain name for which the DNS queries are forwarded.
  required final pulumi.Input<String> domainName,

  /// List of IPv4 addresses for the Amazon STS access.
  required final pulumi.Input<List<String>> ipv4Addresses,

  /// Endpoint policy for Amazon S3 access from the ODB network.
  required final pulumi.Input<String> s3PolicyDocument,

  /// Status of the Zero-ETL access.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'ipv4Addresses': ipv4Addresses,
      's3PolicyDocument': s3PolicyDocument,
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
      s3PolicyDocument: pulumi.decodeInput(
        map['s3PolicyDocument'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
