// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the server managing the lifecycle of volume buckets
class const BucketServerPropertiesResponse({
  /// Certificate Common Name taken from the certificate installed on the bucket server
  required final pulumi.Input<String> certificateCommonName,

  /// The bucket server's certificate expiry date.
  required final pulumi.Input<String> certificateExpiryDate,

  /// The host part of the bucket URL, resolving to the bucket IP address and allowed by the server certificate.
  final pulumi.Input<String?>? fqdn,

  /// The bucket server's IPv4 address
  required final pulumi.Input<String> ipAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateCommonName': certificateCommonName,
      'certificateExpiryDate': certificateExpiryDate,
      'fqdn': ?fqdn,
      'ipAddress': ipAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateCommonName: pulumi.decodeInput(
        map['certificateCommonName'],
        pulumi.decodeString,
      ),
      certificateExpiryDate: pulumi.decodeInput(
        map['certificateExpiryDate'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
    );
  }
}
