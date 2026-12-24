// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A voice receiver.
class const MicrosoftCommonVoiceReceiver({
  /// The country code of the voice receiver.
  required final pulumi.Input<String> countryCode,

  /// The name of the voice receiver. Names must be unique across all receivers within an action group.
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
