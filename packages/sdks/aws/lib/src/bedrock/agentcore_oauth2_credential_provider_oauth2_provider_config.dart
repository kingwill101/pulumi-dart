// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_oauth2_credential_provider_oauth2_provider_config_atlassian_oauth2_provider_config.dart';
import 'agentcore_oauth2_credential_provider_oauth2_provider_config_custom_oauth2_provider_config.dart';
import 'agentcore_oauth2_credential_provider_oauth2_provider_config_github_oauth2_provider_config.dart';
import 'agentcore_oauth2_credential_provider_oauth2_provider_config_google_oauth2_provider_config.dart';
import 'agentcore_oauth2_credential_provider_oauth2_provider_config_included_oauth2_provider_config.dart';
import 'agentcore_oauth2_credential_provider_oauth2_provider_config_linkedin_oauth2_provider_config.dart';
import 'agentcore_oauth2_credential_provider_oauth2_provider_config_microsoft_oauth2_provider_config.dart';
import 'agentcore_oauth2_credential_provider_oauth2_provider_config_salesforce_oauth2_provider_config.dart';
import 'agentcore_oauth2_credential_provider_oauth2_provider_config_slack_oauth2_provider_config.dart';

class const AgentcoreOauth2CredentialProviderOauth2ProviderConfig({
  /// Atlassian OAuth provider configuration. See `atlassianOauth2ProviderConfig` Block below.
  final pulumi.Input<
    AgentcoreOauth2CredentialProviderOauth2ProviderConfigAtlassianOauth2ProviderConfig?
  >?
  atlassianOauth2ProviderConfig,

  /// Custom OAuth2 provider configuration. See `customOauth2ProviderConfig` Block below.
  final pulumi.Input<
    AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfig?
  >?
  customOauth2ProviderConfig,

  /// GitHub OAuth provider configuration. See `githubOauth2ProviderConfig` Block below.
  final pulumi.Input<
    AgentcoreOauth2CredentialProviderOauth2ProviderConfigGithubOauth2ProviderConfig?
  >?
  githubOauth2ProviderConfig,

  /// Google OAuth provider configuration. See `googleOauth2ProviderConfig` Block below.
  final pulumi.Input<
    AgentcoreOauth2CredentialProviderOauth2ProviderConfigGoogleOauth2ProviderConfig?
  >?
  googleOauth2ProviderConfig,

  /// Configuration for an included (vendor-supported) OAuth2 provider, used for the additional supported vendors. See `includedOauth2ProviderConfig` Block below.
  final pulumi.Input<
    AgentcoreOauth2CredentialProviderOauth2ProviderConfigIncludedOauth2ProviderConfig?
  >?
  includedOauth2ProviderConfig,

  /// LinkedIn OAuth provider configuration. See `linkedinOauth2ProviderConfig` Block below.
  final pulumi.Input<
    AgentcoreOauth2CredentialProviderOauth2ProviderConfigLinkedinOauth2ProviderConfig?
  >?
  linkedinOauth2ProviderConfig,

  /// Microsoft OAuth provider configuration. See `microsoftOauth2ProviderConfig` Block below.
  final pulumi.Input<
    AgentcoreOauth2CredentialProviderOauth2ProviderConfigMicrosoftOauth2ProviderConfig?
  >?
  microsoftOauth2ProviderConfig,

  /// Salesforce OAuth provider configuration. See `salesforceOauth2ProviderConfig` Block below.
  final pulumi.Input<
    AgentcoreOauth2CredentialProviderOauth2ProviderConfigSalesforceOauth2ProviderConfig?
  >?
  salesforceOauth2ProviderConfig,

  /// Slack OAuth provider configuration. See `slackOauth2ProviderConfig` Block below.
  final pulumi.Input<
    AgentcoreOauth2CredentialProviderOauth2ProviderConfigSlackOauth2ProviderConfig?
  >?
  slackOauth2ProviderConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'atlassianOauth2ProviderConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOauth2CredentialProviderOauth2ProviderConfigAtlassianOauth2ProviderConfig,
            Map<String, dynamic>
          >(atlassianOauth2ProviderConfig, (value) => value.toMap()),
      'customOauth2ProviderConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfig,
            Map<String, dynamic>
          >(customOauth2ProviderConfig, (value) => value.toMap()),
      'githubOauth2ProviderConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOauth2CredentialProviderOauth2ProviderConfigGithubOauth2ProviderConfig,
            Map<String, dynamic>
          >(githubOauth2ProviderConfig, (value) => value.toMap()),
      'googleOauth2ProviderConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOauth2CredentialProviderOauth2ProviderConfigGoogleOauth2ProviderConfig,
            Map<String, dynamic>
          >(googleOauth2ProviderConfig, (value) => value.toMap()),
      'includedOauth2ProviderConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOauth2CredentialProviderOauth2ProviderConfigIncludedOauth2ProviderConfig,
            Map<String, dynamic>
          >(includedOauth2ProviderConfig, (value) => value.toMap()),
      'linkedinOauth2ProviderConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOauth2CredentialProviderOauth2ProviderConfigLinkedinOauth2ProviderConfig,
            Map<String, dynamic>
          >(linkedinOauth2ProviderConfig, (value) => value.toMap()),
      'microsoftOauth2ProviderConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOauth2CredentialProviderOauth2ProviderConfigMicrosoftOauth2ProviderConfig,
            Map<String, dynamic>
          >(microsoftOauth2ProviderConfig, (value) => value.toMap()),
      'salesforceOauth2ProviderConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOauth2CredentialProviderOauth2ProviderConfigSalesforceOauth2ProviderConfig,
            Map<String, dynamic>
          >(salesforceOauth2ProviderConfig, (value) => value.toMap()),
      'slackOauth2ProviderConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOauth2CredentialProviderOauth2ProviderConfigSlackOauth2ProviderConfig,
            Map<String, dynamic>
          >(slackOauth2ProviderConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      atlassianOauth2ProviderConfig: pulumi.decodeOptionalObjectInput(
        map['atlassianOauth2ProviderConfig'],
        AgentcoreOauth2CredentialProviderOauth2ProviderConfigAtlassianOauth2ProviderConfig
            .fromMap,
      ),
      customOauth2ProviderConfig: pulumi.decodeOptionalObjectInput(
        map['customOauth2ProviderConfig'],
        AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfig
            .fromMap,
      ),
      githubOauth2ProviderConfig: pulumi.decodeOptionalObjectInput(
        map['githubOauth2ProviderConfig'],
        AgentcoreOauth2CredentialProviderOauth2ProviderConfigGithubOauth2ProviderConfig
            .fromMap,
      ),
      googleOauth2ProviderConfig: pulumi.decodeOptionalObjectInput(
        map['googleOauth2ProviderConfig'],
        AgentcoreOauth2CredentialProviderOauth2ProviderConfigGoogleOauth2ProviderConfig
            .fromMap,
      ),
      includedOauth2ProviderConfig: pulumi.decodeOptionalObjectInput(
        map['includedOauth2ProviderConfig'],
        AgentcoreOauth2CredentialProviderOauth2ProviderConfigIncludedOauth2ProviderConfig
            .fromMap,
      ),
      linkedinOauth2ProviderConfig: pulumi.decodeOptionalObjectInput(
        map['linkedinOauth2ProviderConfig'],
        AgentcoreOauth2CredentialProviderOauth2ProviderConfigLinkedinOauth2ProviderConfig
            .fromMap,
      ),
      microsoftOauth2ProviderConfig: pulumi.decodeOptionalObjectInput(
        map['microsoftOauth2ProviderConfig'],
        AgentcoreOauth2CredentialProviderOauth2ProviderConfigMicrosoftOauth2ProviderConfig
            .fromMap,
      ),
      salesforceOauth2ProviderConfig: pulumi.decodeOptionalObjectInput(
        map['salesforceOauth2ProviderConfig'],
        AgentcoreOauth2CredentialProviderOauth2ProviderConfigSalesforceOauth2ProviderConfig
            .fromMap,
      ),
      slackOauth2ProviderConfig: pulumi.decodeOptionalObjectInput(
        map['slackOauth2ProviderConfig'],
        AgentcoreOauth2CredentialProviderOauth2ProviderConfigSlackOauth2ProviderConfig
            .fromMap,
      ),
    );
  }
}
