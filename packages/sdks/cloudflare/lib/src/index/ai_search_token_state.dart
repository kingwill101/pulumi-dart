// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AiSearchToken resources.
class const AiSearchTokenState({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? cfApiId,
  final pulumi.Input<String?>? cfApiKey,
  final pulumi.Input<String?>? createdAt,
  final pulumi.Input<String?>? createdBy,
  final pulumi.Input<bool?>? enabled,
  final pulumi.Input<bool?>? legacy,
  final pulumi.Input<String?>? modifiedAt,
  final pulumi.Input<String?>? modifiedBy,
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'cfApiId': ?cfApiId,
      'cfApiKey': ?cfApiKey,
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'enabled': ?enabled,
      'legacy': ?legacy,
      'modifiedAt': ?modifiedAt,
      'modifiedBy': ?modifiedBy,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      cfApiId: pulumi.decodeOptionalInput(map['cfApiId'], pulumi.decodeString),
      cfApiKey: pulumi.decodeOptionalInput(
        map['cfApiKey'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      legacy: pulumi.decodeOptionalInput(map['legacy'], pulumi.decodeBool),
      modifiedAt: pulumi.decodeOptionalInput(
        map['modifiedAt'],
        pulumi.decodeString,
      ),
      modifiedBy: pulumi.decodeOptionalInput(
        map['modifiedBy'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
