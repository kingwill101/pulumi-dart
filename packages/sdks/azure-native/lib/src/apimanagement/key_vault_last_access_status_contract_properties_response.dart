// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Issue contract Update Properties.
class const KeyVaultLastAccessStatusContractPropertiesResponse({
  /// Last status code for sync and refresh of secret from key vault.
  final pulumi.Input<String?>? code,

  /// Details of the error else empty.
  final pulumi.Input<String?>? message,

  /// Last time secret was accessed. The date conforms to the following format: `yyyy-MM-ddTHH:mm:ssZ` as specified by the ISO 8601 standard.
  final pulumi.Input<String?>? timeStampUtc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'message': ?message,
      'timeStampUtc': ?timeStampUtc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      timeStampUtc: pulumi.decodeOptionalInput(
        map['timeStampUtc'],
        pulumi.decodeString,
      ),
    );
  }
}
