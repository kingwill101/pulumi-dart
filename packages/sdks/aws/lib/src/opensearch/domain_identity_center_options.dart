// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainIdentityCenterOptions({
  final pulumi.Input<bool?>? enabledApiAccess,
  final pulumi.Input<String?>? identityCenterInstanceArn,

  /// Element of the JWT assertion to use for roles. Default is `roles`.
  final pulumi.Input<String?>? rolesKey,

  /// Element of the JWT assertion to use for the user name. Default is `sub`.
  final pulumi.Input<String?>? subjectKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabledApiAccess': ?enabledApiAccess,
      'identityCenterInstanceArn': ?identityCenterInstanceArn,
      'rolesKey': ?rolesKey,
      'subjectKey': ?subjectKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledApiAccess: pulumi.decodeOptionalInput(
        map['enabledApiAccess'],
        pulumi.decodeBool,
      ),
      identityCenterInstanceArn: pulumi.decodeOptionalInput(
        map['identityCenterInstanceArn'],
        pulumi.decodeString,
      ),
      rolesKey: pulumi.decodeOptionalInput(
        map['rolesKey'],
        pulumi.decodeString,
      ),
      subjectKey: pulumi.decodeOptionalInput(
        map['subjectKey'],
        pulumi.decodeString,
      ),
    );
  }
}
