// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetNetworkManagedServiceManagedS3BackupAccess {
  /// List of IPv4 addresses for the Amazon STS access.
  final pulumi.Input<List<String>> ipv4Addresses;
  /// Status of the Zero-ETL access.
  final pulumi.Input<String> status;

  /// Creates a new [GetNetworkManagedServiceManagedS3BackupAccess].
  /// [ipv4Addresses] List of IPv4 addresses for the Amazon STS access.
  /// [status] Status of the Zero-ETL access.
  const GetNetworkManagedServiceManagedS3BackupAccess({
    required this.ipv4Addresses,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv4Addresses': ipv4Addresses,
      'status': status,
    };
  }

  factory GetNetworkManagedServiceManagedS3BackupAccess.fromMap(Map<String, dynamic> map) {
    return GetNetworkManagedServiceManagedS3BackupAccess(
      ipv4Addresses: pulumi.Input.fromValue((map['ipv4Addresses'] as List).cast<String>()),
      status: pulumi.Input.fromValue(map['status'] as String),
    );
  }
}
