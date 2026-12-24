// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessIdentityProvidersResultConfigHeaderAttribute({
  /// attribute name from the IDP
  required final pulumi.Input<String> attributeName,

  /// header that will be added on the request to the origin
  required final pulumi.Input<String> headerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeName': attributeName,
      'headerName': headerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeName: pulumi.decodeInput(
        map['attributeName'],
        pulumi.decodeString,
      ),
      headerName: pulumi.decodeInput(map['headerName'], pulumi.decodeString),
    );
  }
}
