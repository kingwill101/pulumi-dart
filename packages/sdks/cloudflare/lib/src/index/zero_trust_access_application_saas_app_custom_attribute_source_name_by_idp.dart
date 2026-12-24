// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustAccessApplicationSaasAppCustomAttributeSourceNameByIdp({
  /// The UID of the IdP.
  final pulumi.Input<String?>? idpId,

  /// The name of the IdP provided attribute.
  final pulumi.Input<String?>? sourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'idpId': ?idpId, 'sourceName': ?sourceName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idpId: pulumi.decodeOptionalInput(map['idpId'], pulumi.decodeString),
      sourceName: pulumi.decodeOptionalInput(
        map['sourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
