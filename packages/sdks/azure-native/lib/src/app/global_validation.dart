// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'unauthenticated_client_action_v2.dart';

/// The configuration settings that determines the validation flow of users using ContainerApp Service Authentication/Authorization.
class const GlobalValidation({
  /// The paths for which unauthenticated flow would not be redirected to the login page.
  final pulumi.Input<List<String>?>? excludedPaths,

  /// The default authentication provider to use when multiple providers are configured.
  /// This setting is only needed if multiple providers are configured and the unauthenticated client
  /// action is set to "RedirectToLoginPage".
  final pulumi.Input<String?>? redirectToProvider,

  /// The action to take when an unauthenticated client attempts to access the app.
  final pulumi.Input<UnauthenticatedClientActionV2?>?
  unauthenticatedClientAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedPaths': ?excludedPaths,
      'redirectToProvider': ?redirectToProvider,
      'unauthenticatedClientAction':
          ?pulumi.Input.mapOptionalInputValue<
            UnauthenticatedClientActionV2,
            String
          >(unauthenticatedClientAction, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedPaths: pulumi.decodeOptionalInput(
        map['excludedPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      redirectToProvider: pulumi.decodeOptionalInput(
        map['redirectToProvider'],
        pulumi.decodeString,
      ),
      unauthenticatedClientAction: pulumi.decodeEnumOptionalInput(
        map['unauthenticatedClientAction'],
        UnauthenticatedClientActionV2.fromValue,
      ),
    );
  }
}
