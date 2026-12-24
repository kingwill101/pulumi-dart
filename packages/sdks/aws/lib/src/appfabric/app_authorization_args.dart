// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_authorization_credential.dart';
import 'app_authorization_tenant.dart';
import 'app_authorization_timeouts.dart';

/// {@template pulumi_appfabric_app_authorization_app_authorization_args_doc}
/// The set of arguments for AppAuthorization.
/// {@endtemplate}
/// {@macro pulumi_appfabric_app_authorization_app_authorization_args_doc}
class const AppAuthorizationArgs({
  /// Name of the application. For valid values, see the [CreateAppAuthorization API reference](https://docs.aws.amazon.com/appfabric/latest/api/API_CreateAppAuthorization.html).
  required final pulumi.Input<String> app,

  /// ARN of the app bundle to use for the request.
  required final pulumi.Input<String> appBundleArn,

  /// Authorization type for the app authorization. Valid values are `oauth2` and `apiKey`.
  required final pulumi.Input<String> authType,

  /// Credentials for the application, such as an API key or OAuth2 client ID and secret. Specify credentials that match the authorization type for your request. For example, if the authorization type for your request is OAuth2 (`oauth2`), then you should provide only the OAuth2 credentials. See `credential` Block for details.
  required final pulumi.Input<AppAuthorizationCredential> credential,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Information about an application tenant, such as the application display name and identifier. See `tenant` Block for details.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<List<AppAuthorizationTenant>> tenants,
  final pulumi.Input<AppAuthorizationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'app': app,
      'appBundleArn': appBundleArn,
      'authType': authType,
      'credential':
          pulumi.Input.mapInputValue<
            AppAuthorizationCredential,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tenants':
          pulumi.Input.mapInputValue<
            List<AppAuthorizationTenant>,
            List<Map<String, dynamic>>
          >(
            tenants,
            (value) =>
                pulumi.Input.encodeList<
                  AppAuthorizationTenant,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AppAuthorizationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      app: pulumi.decodeInput(map['app'], pulumi.decodeString),
      appBundleArn: pulumi.decodeInput(
        map['appBundleArn'],
        pulumi.decodeString,
      ),
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
      credential: pulumi.decodeObjectInput(
        map['credential'],
        AppAuthorizationCredential.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenants: pulumi.decodeInput(
        map['tenants'],
        (value) =>
            pulumi.decodeObjectList(value, AppAuthorizationTenant.fromMap),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AppAuthorizationTimeouts.fromMap,
      ),
    );
  }
}
