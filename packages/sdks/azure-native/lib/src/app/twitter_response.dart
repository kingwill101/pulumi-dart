// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'twitter_registration_response.dart';

/// The configuration settings of the Twitter provider.
class const TwitterResponse({
  /// &lt;code&gt;false&lt;/code&gt; if the Twitter provider should not be enabled despite the set registration; otherwise, &lt;code&gt;true&lt;/code&gt;.
  final pulumi.Input<bool?>? enabled,

  /// The configuration settings of the app registration for the Twitter provider.
  final pulumi.Input<TwitterRegistrationResponse?>? registration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'registration':
          ?pulumi.Input.mapOptionalInputValue<
            TwitterRegistrationResponse,
            Map<String, dynamic>
          >(registration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      registration: pulumi.decodeOptionalObjectInput(
        map['registration'],
        TwitterRegistrationResponse.fromMap,
      ),
    );
  }
}
