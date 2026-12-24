// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_access_mtls_certificate_zero_trust_access_mtls_certificate_args_doc}
/// The set of arguments for ZeroTrustAccessMtlsCertificate.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_access_mtls_certificate_zero_trust_access_mtls_certificate_args_doc}
class const ZeroTrustAccessMtlsCertificateArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// The hostnames of the applications that will use this certificate.
  final pulumi.Input<List<String>?>? associatedHostnames,

  /// The certificate content.
  required final pulumi.Input<String> certificate,

  /// The name of the certificate.
  required final pulumi.Input<String> name,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'associatedHostnames': ?associatedHostnames,
      'certificate': certificate,
      'name': name,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      associatedHostnames: pulumi.decodeOptionalInput(
        map['associatedHostnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      certificate: pulumi.decodeInput(map['certificate'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
