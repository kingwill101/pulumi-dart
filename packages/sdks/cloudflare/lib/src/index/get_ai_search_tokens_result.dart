// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiSearchTokensResult({
  required final pulumi.Input<String> cfApiId,
  required final pulumi.Input<String> createdAt,
  required final pulumi.Input<String> createdBy,
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<String> id,
  required final pulumi.Input<bool> legacy,
  required final pulumi.Input<String> modifiedAt,
  required final pulumi.Input<String> modifiedBy,
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cfApiId': cfApiId,
      'createdAt': createdAt,
      'createdBy': createdBy,
      'enabled': enabled,
      'id': id,
      'legacy': legacy,
      'modifiedAt': modifiedAt,
      'modifiedBy': modifiedBy,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cfApiId: pulumi.decodeInput(map['cfApiId'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      createdBy: pulumi.decodeInput(map['createdBy'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      legacy: pulumi.decodeInput(map['legacy'], pulumi.decodeBool),
      modifiedAt: pulumi.decodeInput(map['modifiedAt'], pulumi.decodeString),
      modifiedBy: pulumi.decodeInput(map['modifiedBy'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
