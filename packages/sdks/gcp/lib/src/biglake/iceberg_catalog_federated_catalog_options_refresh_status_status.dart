// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IcebergCatalogFederatedCatalogOptionsRefreshStatusStatus({
  /// Output only. The status code, which should be an enum value of google.rpc.Code.
  final pulumi.Input<int?>? code,

  /// Output only. A developer-facing error message in English.
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': ?code, 'message': ?message};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeInt),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}
