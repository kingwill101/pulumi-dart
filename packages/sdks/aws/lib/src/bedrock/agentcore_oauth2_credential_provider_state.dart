// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_oauth2_credential_provider_client_secret_arn.dart';
import 'agentcore_oauth2_credential_provider_oauth2_provider_config.dart';
import 'agentcore_oauth2_credential_provider_timeouts.dart';

/// Input properties used for looking up and filtering AgentcoreOauth2CredentialProvider resources.
class const AgentcoreOauth2CredentialProviderState({
  /// Callback URL to register on the OAuth2 credential provider as an allowed callback URL. This URL is where the OAuth2 authorization server redirects users after they complete the authorization flow.
  final pulumi.Input<String?>? callbackUrl,

  /// ARN of the AWS Secrets Manager secret containing the client secret. See `clientSecretArn` Block below.
  final pulumi.Input<List<AgentcoreOauth2CredentialProviderClientSecretArn>?>?
  clientSecretArns,

  /// ARN of the OAuth2 credential provider.
  final pulumi.Input<String?>? credentialProviderArn,

  /// Vendor of the OAuth2 credential provider. Valid values include `CustomOauth2`, `GithubOauth2`, `GoogleOauth2`, `MicrosoftOauth2`, `SalesforceOauth2`, `SlackOauth2`, `AtlassianOauth2`, `LinkedinOauth2`, and a number of additional supported vendors (e.g. `XOauth2`, `FacebookOauth2`, `SpotifyOauth2`) configured via `includedOauth2ProviderConfig`. Refer to the AWS API for the full, current list.
  final pulumi.Input<String?>? credentialProviderVendor,

  /// Name of the OAuth2 credential provider.
  final pulumi.Input<String?>? name,

  /// OAuth2 provider configuration. Must contain exactly one provider type. See `oauth2ProviderConfig` Block below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<AgentcoreOauth2CredentialProviderOauth2ProviderConfig?>?
  oauth2ProviderConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<AgentcoreOauth2CredentialProviderTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'callbackUrl': ?callbackUrl,
      'clientSecretArns':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreOauth2CredentialProviderClientSecretArn>,
            List<Map<String, dynamic>>
          >(
            clientSecretArns,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreOauth2CredentialProviderClientSecretArn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'credentialProviderArn': ?credentialProviderArn,
      'credentialProviderVendor': ?credentialProviderVendor,
      'name': ?name,
      'oauth2ProviderConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOauth2CredentialProviderOauth2ProviderConfig,
            Map<String, dynamic>
          >(oauth2ProviderConfig, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOauth2CredentialProviderTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      callbackUrl: pulumi.decodeOptionalInput(
        map['callbackUrl'],
        pulumi.decodeString,
      ),
      clientSecretArns: pulumi.decodeOptionalInput(
        map['clientSecretArns'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreOauth2CredentialProviderClientSecretArn.fromMap,
        ),
      ),
      credentialProviderArn: pulumi.decodeOptionalInput(
        map['credentialProviderArn'],
        pulumi.decodeString,
      ),
      credentialProviderVendor: pulumi.decodeOptionalInput(
        map['credentialProviderVendor'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      oauth2ProviderConfig: pulumi.decodeOptionalObjectInput(
        map['oauth2ProviderConfig'],
        AgentcoreOauth2CredentialProviderOauth2ProviderConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentcoreOauth2CredentialProviderTimeouts.fromMap,
      ),
    );
  }
}
