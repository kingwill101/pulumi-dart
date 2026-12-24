// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_authorization_connection_auth_request.dart';
import 'app_authorization_connection_timeouts.dart';

/// {@template pulumi_appfabric_app_authorization_connection_app_authorization_connection_args_doc}
/// The set of arguments for AppAuthorizationConnection.
/// {@endtemplate}
/// {@macro pulumi_appfabric_app_authorization_connection_app_authorization_connection_args_doc}
class const AppAuthorizationConnectionArgs({
  /// ARN or Universal Unique Identifier (UUID) of the app authorization to use for the request.
  required final pulumi.Input<String> appAuthorizationArn,

  /// ARN of the app bundle to use for the request.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> appBundleArn,

  /// OAuth2 authorization information. Required if the app authorization for the request is configured with an OAuth2 (`oauth2`) authorization type. See `authRequest` Block for details.
  final pulumi.Input<AppAuthorizationConnectionAuthRequest?>? authRequest,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<AppAuthorizationConnectionTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appAuthorizationArn': appAuthorizationArn,
      'appBundleArn': appBundleArn,
      'authRequest':
          ?pulumi.Input.mapOptionalInputValue<
            AppAuthorizationConnectionAuthRequest,
            Map<String, dynamic>
          >(authRequest, (value) => value.toMap()),
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AppAuthorizationConnectionTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appAuthorizationArn: pulumi.decodeInput(
        map['appAuthorizationArn'],
        pulumi.decodeString,
      ),
      appBundleArn: pulumi.decodeInput(
        map['appBundleArn'],
        pulumi.decodeString,
      ),
      authRequest: pulumi.decodeOptionalObjectInput(
        map['authRequest'],
        AppAuthorizationConnectionAuthRequest.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AppAuthorizationConnectionTimeouts.fromMap,
      ),
    );
  }
}
