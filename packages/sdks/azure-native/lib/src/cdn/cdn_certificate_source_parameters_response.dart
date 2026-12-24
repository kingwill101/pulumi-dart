// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the parameters for using CDN managed certificate for securing custom domain.
class const CdnCertificateSourceParametersResponse({
  /// Type of certificate used
  required final pulumi.Input<String> certificateType,

  /// Expected value is 'CdnCertificateSourceParameters'.
  required final pulumi.Input<String> typeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateType': certificateType,
      'typeName': typeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateType: pulumi.decodeInput(
        map['certificateType'],
        pulumi.decodeString,
      ),
      typeName: pulumi.decodeInput(map['typeName'], pulumi.decodeString),
    );
  }
}
