// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPhoneConfig({
  /// The After Call Work (ACW) timeout setting, in seconds. Minimum value of 0.
  final pulumi.Input<int?>? afterContactWorkTimeLimit,

  /// When Auto-Accept Call is enabled for an available agent, the agent connects to contacts automatically.
  final pulumi.Input<bool?>? autoAccept,

  /// The phone number for the user's desk phone. Required if `phoneType` is set as `DESK_PHONE`.
  final pulumi.Input<String?>? deskPhoneNumber,

  /// The phone type. Valid values are `DESK_PHONE` and `SOFT_PHONE`.
  required final pulumi.Input<String> phoneType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'afterContactWorkTimeLimit': ?afterContactWorkTimeLimit,
      'autoAccept': ?autoAccept,
      'deskPhoneNumber': ?deskPhoneNumber,
      'phoneType': phoneType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      afterContactWorkTimeLimit: pulumi.decodeOptionalInput(
        map['afterContactWorkTimeLimit'],
        pulumi.decodeInt,
      ),
      autoAccept: pulumi.decodeOptionalInput(
        map['autoAccept'],
        pulumi.decodeBool,
      ),
      deskPhoneNumber: pulumi.decodeOptionalInput(
        map['deskPhoneNumber'],
        pulumi.decodeString,
      ),
      phoneType: pulumi.decodeInput(map['phoneType'], pulumi.decodeString),
    );
  }
}
