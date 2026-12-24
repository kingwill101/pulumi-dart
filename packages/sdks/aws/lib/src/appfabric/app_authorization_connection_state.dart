// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_authorization_connection_auth_request.dart';
import 'app_authorization_connection_tenant.dart';
import 'app_authorization_connection_timeouts.dart';

/// Input properties used for looking up and filtering AppAuthorizationConnection resources.
class const AppAuthorizationConnectionState({
  /// Name of the application.
  final pulumi.Input<String?>? app,

  /// ARN or Universal Unique Identifier (UUID) of the app authorization to use for the request.
  final pulumi.Input<String?>? appAuthorizationArn,

  /// ARN of the app bundle to use for the request.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? appBundleArn,

  /// OAuth2 authorization information. Required if the app authorization for the request is configured with an OAuth2 (`oauth2`) authorization type. See `authRequest` Block for details.
  final pulumi.Input<AppAuthorizationConnectionAuthRequest?>? authRequest,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Information about an application tenant. See `tenant` Block below.
  final pulumi.Input<List<AppAuthorizationConnectionTenant>?>? tenants,
  final pulumi.Input<AppAuthorizationConnectionTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'app': ?app,
      'appAuthorizationArn': ?appAuthorizationArn,
      'appBundleArn': ?appBundleArn,
      'authRequest':
          ?pulumi.Input.mapOptionalInputValue<
            AppAuthorizationConnectionAuthRequest,
            Map<String, dynamic>
          >(authRequest, (value) => value.toMap()),
      'region': ?region,
      'tenants':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppAuthorizationConnectionTenant>,
            List<Map<String, dynamic>>
          >(
            tenants,
            (value) =>
                pulumi.Input.encodeList<
                  AppAuthorizationConnectionTenant,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AppAuthorizationConnectionTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      app: pulumi.decodeOptionalInput(map['app'], pulumi.decodeString),
      appAuthorizationArn: pulumi.decodeOptionalInput(
        map['appAuthorizationArn'],
        pulumi.decodeString,
      ),
      appBundleArn: pulumi.decodeOptionalInput(
        map['appBundleArn'],
        pulumi.decodeString,
      ),
      authRequest: pulumi.decodeOptionalObjectInput(
        map['authRequest'],
        AppAuthorizationConnectionAuthRequest.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tenants: pulumi.decodeOptionalInput(
        map['tenants'],
        (value) => pulumi.decodeObjectList(
          value,
          AppAuthorizationConnectionTenant.fromMap,
        ),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AppAuthorizationConnectionTimeouts.fromMap,
      ),
    );
  }
}
