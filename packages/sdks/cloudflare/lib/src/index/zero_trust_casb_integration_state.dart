// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_casb_integration_anthropic.dart';
import 'zero_trust_casb_integration_aws.dart';
import 'zero_trust_casb_integration_box.dart';
import 'zero_trust_casb_integration_google_cloud_platform.dart';
import 'zero_trust_casb_integration_google_workspace.dart';
import 'zero_trust_casb_integration_openai.dart';

/// Input properties used for looking up and filtering ZeroTrustCasbIntegration resources.
class const ZeroTrustCasbIntegrationState({
  /// Cloudflare account identifier.
  final pulumi.Input<String?>? accountId,

  /// Anthropic integration configuration.
  final pulumi.Input<ZeroTrustCasbIntegrationAnthropic?>? anthropic,

  /// AWS integration configuration.
  final pulumi.Input<ZeroTrustCasbIntegrationAws?>? aws,

  /// Box integration configuration.
  final pulumi.Input<ZeroTrustCasbIntegrationBox?>? box,

  /// DLP profile IDs to associate with the integration.
  final pulumi.Input<List<String>?>? dlpProfiles,

  /// Google Cloud Platform integration configuration.
  final pulumi.Input<ZeroTrustCasbIntegrationGoogleCloudPlatform?>?
  googleCloudPlatform,

  /// Google Workspace integration configuration.
  final pulumi.Input<ZeroTrustCasbIntegrationGoogleWorkspace?>? googleWorkspace,

  /// Name of the integration.
  final pulumi.Input<String?>? name,

  /// OpenAI integration configuration.
  final pulumi.Input<ZeroTrustCasbIntegrationOpenai?>? openai,

  /// Whether the integration is paused.
  final pulumi.Input<bool?>? paused,

  /// Permission scopes granted to the integration.
  final pulumi.Input<List<String>?>? permissions,

  /// Secure digest of the confidential arguments. Managed by the provider.
  final pulumi.Input<String?>? secretsDigest,

  /// Use cases to enroll the integration in.
  final pulumi.Input<List<String>?>? useCases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'anthropic':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustCasbIntegrationAnthropic,
            Map<String, dynamic>
          >(anthropic, (value) => value.toMap()),
      'aws':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustCasbIntegrationAws,
            Map<String, dynamic>
          >(aws, (value) => value.toMap()),
      'box':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustCasbIntegrationBox,
            Map<String, dynamic>
          >(box, (value) => value.toMap()),
      'dlpProfiles': ?dlpProfiles,
      'googleCloudPlatform':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustCasbIntegrationGoogleCloudPlatform,
            Map<String, dynamic>
          >(googleCloudPlatform, (value) => value.toMap()),
      'googleWorkspace':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustCasbIntegrationGoogleWorkspace,
            Map<String, dynamic>
          >(googleWorkspace, (value) => value.toMap()),
      'name': ?name,
      'openai':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustCasbIntegrationOpenai,
            Map<String, dynamic>
          >(openai, (value) => value.toMap()),
      'paused': ?paused,
      'permissions': ?permissions,
      'secretsDigest': ?secretsDigest,
      'useCases': ?useCases,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      anthropic: pulumi.decodeOptionalObjectInput(
        map['anthropic'],
        ZeroTrustCasbIntegrationAnthropic.fromMap,
      ),
      aws: pulumi.decodeOptionalObjectInput(
        map['aws'],
        ZeroTrustCasbIntegrationAws.fromMap,
      ),
      box: pulumi.decodeOptionalObjectInput(
        map['box'],
        ZeroTrustCasbIntegrationBox.fromMap,
      ),
      dlpProfiles: pulumi.decodeOptionalInput(
        map['dlpProfiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      googleCloudPlatform: pulumi.decodeOptionalObjectInput(
        map['googleCloudPlatform'],
        ZeroTrustCasbIntegrationGoogleCloudPlatform.fromMap,
      ),
      googleWorkspace: pulumi.decodeOptionalObjectInput(
        map['googleWorkspace'],
        ZeroTrustCasbIntegrationGoogleWorkspace.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      openai: pulumi.decodeOptionalObjectInput(
        map['openai'],
        ZeroTrustCasbIntegrationOpenai.fromMap,
      ),
      paused: pulumi.decodeOptionalInput(map['paused'], pulumi.decodeBool),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      secretsDigest: pulumi.decodeOptionalInput(
        map['secretsDigest'],
        pulumi.decodeString,
      ),
      useCases: pulumi.decodeOptionalInput(
        map['useCases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
