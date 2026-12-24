// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getMtlsCertificateAssociations.
class const GetMtlsCertificateAssociationsResult({
  /// Identifier.
  final String? accountId,

  /// Certificate identifier tag.
  final String? mtlsCertificateId,

  /// The service using the certificate.
  final String? service,

  /// Certificate deployment status for the given service.
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'mtlsCertificateId': ?mtlsCertificateId,
      'service': ?service,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      mtlsCertificateId: pulumi.decodeOptional(
        map['mtlsCertificateId'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeOptional(map['service'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
