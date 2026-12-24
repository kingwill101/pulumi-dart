// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_authorization_credential.dart';
import 'app_authorization_tenant.dart';
import 'app_authorization_timeouts.dart';

/// Input properties used for looking up and filtering AppAuthorization resources.
class const AppAuthorizationState({
  /// Name of the application. For valid values, see the [CreateAppAuthorization API reference](https://docs.aws.amazon.com/appfabric/latest/api/API_CreateAppAuthorization.html).
  final pulumi.Input<String?>? app,

  /// ARN of the app bundle to use for the request.
  final pulumi.Input<String?>? appBundleArn,

  /// ARN of the App Authorization.
  final pulumi.Input<String?>? arn,

  /// Authorization type for the app authorization. Valid values are `oauth2` and `apiKey`.
  final pulumi.Input<String?>? authType,

  /// Application URL for the OAuth flow.
  final pulumi.Input<String?>? authUrl,

  /// Timestamp of when the app authorization was created.
  final pulumi.Input<String?>? createdAt,

  /// Credentials for the application, such as an API key or OAuth2 client ID and secret. Specify credentials that match the authorization type for your request. For example, if the authorization type for your request is OAuth2 (`oauth2`), then you should provide only the OAuth2 credentials. See `credential` Block for details.
  final pulumi.Input<AppAuthorizationCredential?>? credential,

  /// User persona of the app authorization.
  final pulumi.Input<String?>? persona,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Information about an application tenant, such as the application display name and identifier. See `tenant` Block for details.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<AppAuthorizationTenant>?>? tenants,
  final pulumi.Input<AppAuthorizationTimeouts?>? timeouts,

  /// Timestamp of when the app authorization was last updated.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'app': ?app,
      'appBundleArn': ?appBundleArn,
      'arn': ?arn,
      'authType': ?authType,
      'authUrl': ?authUrl,
      'createdAt': ?createdAt,
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            AppAuthorizationCredential,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'persona': ?persona,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'tenants':
          ?pulumi.Input.mapOptionalInputValue<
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
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      app: pulumi.decodeOptionalInput(map['app'], pulumi.decodeString),
      appBundleArn: pulumi.decodeOptionalInput(
        map['appBundleArn'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      authType: pulumi.decodeOptionalInput(
        map['authType'],
        pulumi.decodeString,
      ),
      authUrl: pulumi.decodeOptionalInput(map['authUrl'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        AppAuthorizationCredential.fromMap,
      ),
      persona: pulumi.decodeOptionalInput(map['persona'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenants: pulumi.decodeOptionalInput(
        map['tenants'],
        (value) =>
            pulumi.decodeObjectList(value, AppAuthorizationTenant.fromMap),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AppAuthorizationTimeouts.fromMap,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
