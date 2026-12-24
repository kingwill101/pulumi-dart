// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultSaasAppCustomAttributeSourceNameByIdp({
  /// The UID of the IdP.
  required final pulumi.Input<String> idpId,

  /// The name of the IdP provided attribute.
  required final pulumi.Input<String> sourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'idpId': idpId, 'sourceName': sourceName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idpId: pulumi.decodeInput(map['idpId'], pulumi.decodeString),
      sourceName: pulumi.decodeInput(map['sourceName'], pulumi.decodeString),
    );
  }
}
