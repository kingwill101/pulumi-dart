// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dapr_response.dart';
import 'identity_settings_response.dart';
import 'ingress_response.dart';
import 'registry_credentials_response.dart';
import 'runtime_response.dart';
import 'secret_response.dart';
import 'service_response.dart';

/// Non versioned Container App configuration properties that define the mutable settings of a Container app
class ConfigurationResponse {
  /// ActiveRevisionsMode controls how active revisions are handled for the Container app:
  /// &lt;list&gt;&lt;item&gt;Single: Only one revision can be active at a time. Traffic weights cannot be used. This is the default.&lt;/item&gt;&lt;item&gt;Multiple: Multiple revisions can be active, including optional traffic weights and labels.&lt;/item&gt;&lt;item&gt;Labels: Only revisions with labels are active. Traffic weights can be applied to labels.&lt;/item&gt;&lt;/list&gt;
  final pulumi.Input<String?>? activeRevisionsMode;

  /// Dapr configuration for the Container App.
  final pulumi.Input<DaprResponse?>? dapr;

  /// Optional settings for Managed Identities that are assigned to the Container App. If a Managed Identity is not specified here, default settings will be used.
  final pulumi.Input<List<IdentitySettingsResponse>?>? identitySettings;

  /// Ingress configurations.
  final pulumi.Input<IngressResponse?>? ingress;

  /// Optional. Max inactive revisions a Container App can have.
  final pulumi.Input<int?>? maxInactiveRevisions;

  /// Collection of private container registry credentials for containers used by the Container app
  final pulumi.Input<List<RegistryCredentialsResponse>?>? registries;

  /// Optional. The percent of the total number of replicas that must be brought up before revision transition occurs. Defaults to 100 when none is given. Value must be greater than 0 and less than or equal to 100.
  final pulumi.Input<int?>? revisionTransitionThreshold;

  /// App runtime configuration for the Container App.
  final pulumi.Input<RuntimeResponse?>? runtime;

  /// Collection of secrets used by a Container app
  final pulumi.Input<List<SecretResponse>?>? secrets;

  /// Container App to be a dev Container App Service
  final pulumi.Input<ServiceResponse?>? service;

  /// Required in labels revisions mode. Label to apply to newly created revision.
  final pulumi.Input<String?>? targetLabel;

  /// Creates a new [ConfigurationResponse].
  /// [activeRevisionsMode] ActiveRevisionsMode controls how active revisions are handled for the Container app:
  /// [dapr] Dapr configuration for the Container App.
  /// [identitySettings] Optional settings for Managed Identities that are assigned to the Container App. If a Managed Identity is not specified here, default settings will be used.
  /// [ingress] Ingress configurations.
  /// [maxInactiveRevisions] Optional. Max inactive revisions a Container App can have.
  /// [registries] Collection of private container registry credentials for containers used by the Container app
  /// [revisionTransitionThreshold] Optional. The percent of the total number of replicas that must be brought up before revision transition occurs. Defaults to 100 when none is given. Value must be greater than 0 and less than or equal to 100.
  /// [runtime] App runtime configuration for the Container App.
  /// [secrets] Collection of secrets used by a Container app
  /// [service] Container App to be a dev Container App Service
  /// [targetLabel] Required in labels revisions mode. Label to apply to newly created revision.
  new({
    pulumi.Input<String?>? activeRevisionsMode,
    this.dapr,
    this.identitySettings,
    this.ingress,
    this.maxInactiveRevisions,
    this.registries,
    this.revisionTransitionThreshold,
    this.runtime,
    this.secrets,
    this.service,
    this.targetLabel,
  }) : activeRevisionsMode =
           activeRevisionsMode ?? pulumi.Input.fromValue('Single');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeRevisionsMode': ?activeRevisionsMode,
      'dapr':
          ?pulumi.Input.mapOptionalInputValue<
            DaprResponse,
            Map<String, dynamic>
          >(dapr, (value) => value.toMap()),
      'identitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<IdentitySettingsResponse>,
            List<Map<String, dynamic>>
          >(
            identitySettings,
            (value) =>
                pulumi.Input.encodeList<
                  IdentitySettingsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ingress':
          ?pulumi.Input.mapOptionalInputValue<
            IngressResponse,
            Map<String, dynamic>
          >(ingress, (value) => value.toMap()),
      'maxInactiveRevisions': ?maxInactiveRevisions,
      'registries':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegistryCredentialsResponse>,
            List<Map<String, dynamic>>
          >(
            registries,
            (value) =>
                pulumi.Input.encodeList<
                  RegistryCredentialsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'revisionTransitionThreshold': ?revisionTransitionThreshold,
      'runtime':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeResponse,
            Map<String, dynamic>
          >(runtime, (value) => value.toMap()),
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecretResponse>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<SecretResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'service':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceResponse,
            Map<String, dynamic>
          >(service, (value) => value.toMap()),
      'targetLabel': ?targetLabel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeRevisionsMode: pulumi.decodeOptionalInput(
        map['activeRevisionsMode'],
        pulumi.decodeString,
      ),
      dapr: pulumi.decodeOptionalObjectInput(map['dapr'], DaprResponse.fromMap),
      identitySettings: pulumi.decodeOptionalInput(
        map['identitySettings'],
        (value) =>
            pulumi.decodeObjectList(value, IdentitySettingsResponse.fromMap),
      ),
      ingress: pulumi.decodeOptionalObjectInput(
        map['ingress'],
        IngressResponse.fromMap,
      ),
      maxInactiveRevisions: pulumi.decodeOptionalInput(
        map['maxInactiveRevisions'],
        pulumi.decodeInt,
      ),
      registries: pulumi.decodeOptionalInput(
        map['registries'],
        (value) =>
            pulumi.decodeObjectList(value, RegistryCredentialsResponse.fromMap),
      ),
      revisionTransitionThreshold: pulumi.decodeOptionalInput(
        map['revisionTransitionThreshold'],
        pulumi.decodeInt,
      ),
      runtime: pulumi.decodeOptionalObjectInput(
        map['runtime'],
        RuntimeResponse.fromMap,
      ),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(value, SecretResponse.fromMap),
      ),
      service: pulumi.decodeOptionalObjectInput(
        map['service'],
        ServiceResponse.fromMap,
      ),
      targetLabel: pulumi.decodeOptionalInput(
        map['targetLabel'],
        pulumi.decodeString,
      ),
    );
  }
}
