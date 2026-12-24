// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiGatewayDynamicRoutingRouteVersion({
  /// Available values: "true", "false".
  final pulumi.Input<String?>? active,
  final pulumi.Input<String?>? createdAt,
  final pulumi.Input<String?>? data,
  final pulumi.Input<bool?>? isValid,
  final pulumi.Input<String?>? versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'createdAt': ?createdAt,
      'data': ?data,
      'isValid': ?isValid,
      'versionId': ?versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
      isValid: pulumi.decodeOptionalInput(map['isValid'], pulumi.decodeBool),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
    );
  }
}
