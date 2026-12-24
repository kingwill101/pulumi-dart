// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountRouting({
  /// Specifies the kind of network routing opted by the user. Possible values are `InternetRouting` and `MicrosoftRouting`. Defaults to `MicrosoftRouting`.
  final pulumi.Input<String?>? choice,

  /// Should internet routing storage endpoints be published? Defaults to `false`.
  final pulumi.Input<bool?>? publishInternetEndpoints,

  /// Should Microsoft routing storage endpoints be published? Defaults to `false`.
  final pulumi.Input<bool?>? publishMicrosoftEndpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'choice': ?choice,
      'publishInternetEndpoints': ?publishInternetEndpoints,
      'publishMicrosoftEndpoints': ?publishMicrosoftEndpoints,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      choice: pulumi.decodeOptionalInput(map['choice'], pulumi.decodeString),
      publishInternetEndpoints: pulumi.decodeOptionalInput(
        map['publishInternetEndpoints'],
        pulumi.decodeBool,
      ),
      publishMicrosoftEndpoints: pulumi.decodeOptionalInput(
        map['publishMicrosoftEndpoints'],
        pulumi.decodeBool,
      ),
    );
  }
}
