// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkManagedServiceCrossRegionS3RestoreSourcesAccess({
  /// List of IPv4 addresses for the Amazon STS access.
  required final pulumi.Input<List<String>> ipv4Addresses,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  required final pulumi.Input<String> region,

  /// Status of the Zero-ETL access.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv4Addresses': ipv4Addresses,
      'region': region,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4Addresses: pulumi.decodeInput(
        map['ipv4Addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
