// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listOrderDCAccessCode.
class const ListOrderDCAccessCodeResult({
  /// DCAccess Code for the Self Managed shipment.
  final String? authCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'authCode': ?authCode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authCode: pulumi.decodeOptional(map['authCode'], pulumi.decodeString),
    );
  }
}
