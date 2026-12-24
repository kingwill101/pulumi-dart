// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'line_registration_response.dart';

/// The parameters to provide for the Line channel.
class const LineChannelPropertiesResponse({
  /// Callback Url to enter in line registration.
  required final pulumi.Input<String> callbackUrl,

  /// Whether this channel is validated for the bot
  required final pulumi.Input<bool> isValidated,

  /// The list of line channel registrations
  required final pulumi.Input<List<LineRegistrationResponse>> lineRegistrations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'callbackUrl': callbackUrl,
      'isValidated': isValidated,
      'lineRegistrations':
          pulumi.Input.mapInputValue<
            List<LineRegistrationResponse>,
            List<Map<String, dynamic>>
          >(
            lineRegistrations,
            (value) =>
                pulumi.Input.encodeList<
                  LineRegistrationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      callbackUrl: pulumi.decodeInput(map['callbackUrl'], pulumi.decodeString),
      isValidated: pulumi.decodeInput(map['isValidated'], pulumi.decodeBool),
      lineRegistrations: pulumi.decodeInput(
        map['lineRegistrations'],
        (value) =>
            pulumi.decodeObjectList(value, LineRegistrationResponse.fromMap),
      ),
    );
  }
}
