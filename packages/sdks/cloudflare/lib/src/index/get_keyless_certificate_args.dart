// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_keyless_certificate_get_keyless_certificate_args_doc}
/// Arguments for getKeylessCertificate.
/// {@endtemplate}
/// {@macro pulumi_index_get_keyless_certificate_get_keyless_certificate_args_doc}
class const GetKeylessCertificateArgs({
  /// Keyless certificate identifier tag.
  required final pulumi.Input<String> keylessCertificateId,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keylessCertificateId': keylessCertificateId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keylessCertificateId: pulumi.decodeInput(
        map['keylessCertificateId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
