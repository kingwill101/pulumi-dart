// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkManagedServiceManagedS3BackupAccess({
  /// List of IPv4 addresses for the Amazon STS access.
  required final pulumi.Input<List<String>> ipv4Addresses,

  /// Status of the Zero-ETL access.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipv4Addresses': ipv4Addresses, 'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4Addresses: pulumi.decodeInput(
        map['ipv4Addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
