// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiGatewayDynamicRoutingVersion({
  /// Available values: "true", "false".
  required final pulumi.Input<String> active,
  required final pulumi.Input<String> createdAt,
  required final pulumi.Input<String> data,
  required final pulumi.Input<bool> isValid,
  required final pulumi.Input<String> versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': active,
      'createdAt': createdAt,
      'data': data,
      'isValid': isValid,
      'versionId': versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeInput(map['active'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      data: pulumi.decodeInput(map['data'], pulumi.decodeString),
      isValid: pulumi.decodeInput(map['isValid'], pulumi.decodeBool),
      versionId: pulumi.decodeInput(map['versionId'], pulumi.decodeString),
    );
  }
}
