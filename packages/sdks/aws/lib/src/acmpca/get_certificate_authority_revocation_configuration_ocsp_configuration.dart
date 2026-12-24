// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCertificateAuthorityRevocationConfigurationOcspConfiguration({
  /// Boolean value that specifies whether a custom OCSP responder is enabled.
  required final pulumi.Input<bool> enabled,

  /// A CNAME specifying a customized OCSP domain.
  required final pulumi.Input<String> ocspCustomCname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'ocspCustomCname': ocspCustomCname,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      ocspCustomCname: pulumi.decodeInput(
        map['ocspCustomCname'],
        pulumi.decodeString,
      ),
    );
  }
}
