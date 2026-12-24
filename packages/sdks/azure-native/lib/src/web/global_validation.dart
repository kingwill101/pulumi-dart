// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'unauthenticated_client_action_v2.dart';

/// The configuration settings that determines the validation flow of users using App Service Authentication/Authorization.
class const GlobalValidation({
  /// The paths for which unauthenticated flow would not be redirected to the login page.
  final pulumi.Input<List<String>?>? excludedPaths,

  /// The default authentication provider to use when multiple providers are configured.
  /// This setting is only needed if multiple providers are configured and the unauthenticated client
  /// action is set to "RedirectToLoginPage".
  final pulumi.Input<String?>? redirectToProvider,

  /// &lt;code&gt;true&lt;/code&gt; if the authentication flow is required any request is made; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? requireAuthentication,

  /// The action to take when an unauthenticated client attempts to access the app.
  final pulumi.Input<UnauthenticatedClientActionV2?>?
  unauthenticatedClientAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedPaths': ?excludedPaths,
      'redirectToProvider': ?redirectToProvider,
      'requireAuthentication': ?requireAuthentication,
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
      requireAuthentication: pulumi.decodeOptionalInput(
        map['requireAuthentication'],
        pulumi.decodeBool,
      ),
      unauthenticatedClientAction: pulumi.decodeEnumOptionalInput(
        map['unauthenticatedClientAction'],
        UnauthenticatedClientActionV2.fromValue,
      ),
    );
  }
}
