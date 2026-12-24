// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_portal_options_sign_in_options.dart';

class const ApplicationPortalOptions({
  /// Sign-in options for the access portal. See `signInOptions` below.
  final pulumi.Input<ApplicationPortalOptionsSignInOptions?>? signInOptions,

  /// Indicates whether this application is visible in the access portal. Valid values are `ENABLED` and `DISABLED`.
  final pulumi.Input<String?>? visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'signInOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationPortalOptionsSignInOptions,
            Map<String, dynamic>
          >(signInOptions, (value) => value.toMap()),
      'visibility': ?visibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      signInOptions: pulumi.decodeOptionalObjectInput(
        map['signInOptions'],
        ApplicationPortalOptionsSignInOptions.fromMap,
      ),
      visibility: pulumi.decodeOptionalInput(
        map['visibility'],
        pulumi.decodeString,
      ),
    );
  }
}
