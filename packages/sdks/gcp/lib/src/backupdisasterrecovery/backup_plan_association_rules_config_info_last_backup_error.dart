// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackupPlanAssociationRulesConfigInfoLastBackupError({
  /// (Output)
  /// The status code, which should be an enum value of [google.rpc.Code]
  final pulumi.Input<double?>? code,

  /// (Output)
  /// A developer-facing error message, which should be in English.
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': ?code, 'message': ?message};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeNumber),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}
