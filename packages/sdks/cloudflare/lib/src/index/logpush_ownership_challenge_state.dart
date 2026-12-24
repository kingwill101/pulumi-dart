// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LogpushOwnershipChallenge resources.
class const LogpushOwnershipChallengeState({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// Uniquely identifies a resource (such as an s3 bucket) where data. will be pushed. Additional configuration parameters supported by the destination may be included.
  final pulumi.Input<String?>? destinationConf,
  final pulumi.Input<String?>? filename,
  final pulumi.Input<String?>? message,
  final pulumi.Input<bool?>? valid,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'destinationConf': ?destinationConf,
      'filename': ?filename,
      'message': ?message,
      'valid': ?valid,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      destinationConf: pulumi.decodeOptionalInput(
        map['destinationConf'],
        pulumi.decodeString,
      ),
      filename: pulumi.decodeOptionalInput(
        map['filename'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      valid: pulumi.decodeOptionalInput(map['valid'], pulumi.decodeBool),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
