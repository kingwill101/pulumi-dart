// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the server managing the lifecycle of volume buckets
class const BucketServerProperties({
  /// A base64-encoded PEM file, which includes both the bucket server's certificate and private key. It is used to authenticate the user and allows access to volume data in a read-only manner.
  final pulumi.Input<String?>? certificateObject,

  /// The host part of the bucket URL, resolving to the bucket IP address and allowed by the server certificate.
  final pulumi.Input<String?>? fqdn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateObject': ?certificateObject,
      'fqdn': ?fqdn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateObject: pulumi.decodeOptionalInput(
        map['certificateObject'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
    );
  }
}
