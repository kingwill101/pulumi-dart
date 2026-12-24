// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ca_certs_cert.dart';

/// Result data returned by getCaCerts.
class const GetCaCertsResult({
  /// SHA1 fingerprint of the currently active CA certificate.
  final String? activeVersion,

  /// A list of server CA certificates for the instance. Each contains:
  final List<GetCaCertsCert>? certs,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instance,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeVersion': ?activeVersion,
      'certs': ?switch (certs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetCaCertsCert, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'instance': ?instance,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeVersion: pulumi.decodeOptional(
        map['activeVersion'],
        pulumi.decodeString,
      ),
      certs: pulumi.decodeOptional(
        map['certs'],
        (value) => pulumi.decodeObjectList(value, GetCaCertsCert.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instance: pulumi.decodeOptional(map['instance'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
