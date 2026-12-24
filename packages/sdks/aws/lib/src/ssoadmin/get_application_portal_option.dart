// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_portal_option_sign_in_option.dart';

class const GetApplicationPortalOption({
  /// Sign-in options for the access portal. See `signInOptions` Block below.
  required final pulumi.Input<List<GetApplicationPortalOptionSignInOption>>
  signInOptions,

  /// Whether the application is visible in the access portal.
  required final pulumi.Input<String> visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'signInOptions':
          pulumi.Input.mapInputValue<
            List<GetApplicationPortalOptionSignInOption>,
            List<Map<String, dynamic>>
          >(
            signInOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationPortalOptionSignInOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'visibility': visibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      signInOptions: pulumi.decodeInput(
        map['signInOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationPortalOptionSignInOption.fromMap,
        ),
      ),
      visibility: pulumi.decodeInput(map['visibility'], pulumi.decodeString),
    );
  }
}
