// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustAccessIdentityProviderConfigHeaderAttribute({
  /// attribute name from the IDP
  final pulumi.Input<String?>? attributeName,

  /// header that will be added on the request to the origin
  final pulumi.Input<String?>? headerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeName': ?attributeName,
      'headerName': ?headerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeName: pulumi.decodeOptionalInput(
        map['attributeName'],
        pulumi.decodeString,
      ),
      headerName: pulumi.decodeOptionalInput(
        map['headerName'],
        pulumi.decodeString,
      ),
    );
  }
}
