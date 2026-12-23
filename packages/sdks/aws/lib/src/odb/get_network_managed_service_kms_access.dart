// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetNetworkManagedServiceKmsAccess {
  /// Domain name for which the DNS queries are forwarded.
  final pulumi.Input<String> domainName;
  /// List of IPv4 addresses for the Amazon STS access.
  final pulumi.Input<List<String>> ipv4Addresses;
  /// Endpoint policy for the Amazon KMS access.
  final pulumi.Input<String> kmsPolicyDocument;
  /// Status of the Zero-ETL access.
  final pulumi.Input<String> status;

  /// Creates a new [GetNetworkManagedServiceKmsAccess].
  /// [domainName] Domain name for which the DNS queries are forwarded.
  /// [ipv4Addresses] List of IPv4 addresses for the Amazon STS access.
  /// [kmsPolicyDocument] Endpoint policy for the Amazon KMS access.
  /// [status] Status of the Zero-ETL access.
  const GetNetworkManagedServiceKmsAccess({
    required this.domainName,
    required this.ipv4Addresses,
    required this.kmsPolicyDocument,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'ipv4Addresses': ipv4Addresses,
      'kmsPolicyDocument': kmsPolicyDocument,
      'status': status,
    };
  }

  factory GetNetworkManagedServiceKmsAccess.fromMap(Map<String, dynamic> map) {
    return GetNetworkManagedServiceKmsAccess(
      domainName: pulumi.Input.fromValue(map['domainName'] as String),
      ipv4Addresses: pulumi.Input.fromValue((map['ipv4Addresses'] as List).cast<String>()),
      kmsPolicyDocument: pulumi.Input.fromValue(map['kmsPolicyDocument'] as String),
      status: pulumi.Input.fromValue(map['status'] as String),
    );
  }
}
