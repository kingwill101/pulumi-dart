// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetActionGroupVoiceReceiver({
  /// The country code of the voice receiver.
  required final pulumi.Input<String> countryCode,

  /// Specifies the name of the Action Group.
  required final pulumi.Input<String> name,

  /// The phone number of the voice receiver.
  required final pulumi.Input<String> phoneNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'countryCode': countryCode,
      'name': name,
      'phoneNumber': phoneNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      countryCode: pulumi.decodeInput(map['countryCode'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      phoneNumber: pulumi.decodeInput(map['phoneNumber'], pulumi.decodeString),
    );
  }
}
