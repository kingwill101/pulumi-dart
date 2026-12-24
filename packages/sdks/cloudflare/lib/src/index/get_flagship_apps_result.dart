// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFlagshipAppsResult({
  required final pulumi.Input<String> createdAt,
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> updatedAt,

  /// Email of the actor who last modified the app, or `edge-gateway` for gateway-authenticated changes.
  required final pulumi.Input<String> updatedBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'id': id,
      'name': name,
      'updatedAt': updatedAt,
      'updatedBy': updatedBy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      updatedBy: pulumi.decodeInput(map['updatedBy'], pulumi.decodeString),
    );
  }
}
