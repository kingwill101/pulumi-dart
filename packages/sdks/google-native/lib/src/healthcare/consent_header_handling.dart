// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'consent_header_handling_profile.dart';

/// How the server handles the consent header.
class const ConsentHeaderHandling({
  /// Optional. Specifies the default server behavior when the header is empty. If not specified, the `ScopeProfile.PERMIT_EMPTY_SCOPE` option is used.
  final pulumi.Input<ConsentHeaderHandlingProfile?>? profile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'profile':
          ?pulumi.Input.mapOptionalInputValue<
            ConsentHeaderHandlingProfile,
            String
          >(profile, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profile: pulumi.decodeEnumOptionalInput(
        map['profile'],
        ConsentHeaderHandlingProfile.fromValue,
      ),
    );
  }
}
