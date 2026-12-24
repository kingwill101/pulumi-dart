// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Radius client root certificate of P2SVpnServerConfiguration.
class const P2SVpnServerConfigRadiusClientRootCertificate({
  /// A unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String?>? etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The Radius client root certificate thumbprint.
  final pulumi.Input<String?>? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'thumbprint': ?thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
