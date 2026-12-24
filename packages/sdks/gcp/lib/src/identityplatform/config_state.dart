// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_blocking_functions.dart';
import 'config_client.dart';
import 'config_mfa.dart';
import 'config_monitoring.dart';
import 'config_multi_tenant.dart';
import 'config_quota.dart';
import 'config_sign_in.dart';
import 'config_sms_region_config.dart';

/// Input properties used for looking up and filtering Config resources.
class const ConfigState({
  /// List of domains authorized for OAuth redirects.
  final pulumi.Input<List<String>?>? authorizedDomains,

  /// Whether anonymous users will be auto-deleted after a period of 30 days
  final pulumi.Input<bool?>? autodeleteAnonymousUsers,

  /// Configuration related to blocking functions.
  /// Structure is documented below.
  final pulumi.Input<ConfigBlockingFunctions?>? blockingFunctions,

  /// Options related to how clients making requests on behalf of a project should be configured.
  /// Structure is documented below.
  final pulumi.Input<ConfigClient?>? client,

  /// Options related to how clients making requests on behalf of a project should be configured.
  /// Structure is documented below.
  final pulumi.Input<ConfigMfa?>? mfa,

  /// Configuration related to monitoring project activity.
  /// Structure is documented below.
  final pulumi.Input<ConfigMonitoring?>? monitoring,

  /// Configuration related to multi-tenant functionality.
  /// Structure is documented below.
  final pulumi.Input<ConfigMultiTenant?>? multiTenant,

  /// The name of the Config resource
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Configuration related to quotas.
  /// Structure is documented below.
  final pulumi.Input<ConfigQuota?>? quota,

  /// Configuration related to local sign in methods.
  /// Structure is documented below.
  final pulumi.Input<ConfigSignIn?>? signIn,

  /// Configures the regions where users are allowed to send verification SMS for the project or tenant. This is based on the calling code of the destination phone number.
  /// Structure is documented below.
  final pulumi.Input<ConfigSmsRegionConfig?>? smsRegionConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizedDomains': ?authorizedDomains,
      'autodeleteAnonymousUsers': ?autodeleteAnonymousUsers,
      'blockingFunctions':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigBlockingFunctions,
            Map<String, dynamic>
          >(blockingFunctions, (value) => value.toMap()),
      'client':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigClient,
            Map<String, dynamic>
          >(client, (value) => value.toMap()),
      'mfa':
          ?pulumi.Input.mapOptionalInputValue<ConfigMfa, Map<String, dynamic>>(
            mfa,
            (value) => value.toMap(),
          ),
      'monitoring':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigMonitoring,
            Map<String, dynamic>
          >(monitoring, (value) => value.toMap()),
      'multiTenant':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigMultiTenant,
            Map<String, dynamic>
          >(multiTenant, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'quota':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigQuota,
            Map<String, dynamic>
          >(quota, (value) => value.toMap()),
      'signIn':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigSignIn,
            Map<String, dynamic>
          >(signIn, (value) => value.toMap()),
      'smsRegionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigSmsRegionConfig,
            Map<String, dynamic>
          >(smsRegionConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizedDomains: pulumi.decodeOptionalInput(
        map['authorizedDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autodeleteAnonymousUsers: pulumi.decodeOptionalInput(
        map['autodeleteAnonymousUsers'],
        pulumi.decodeBool,
      ),
      blockingFunctions: pulumi.decodeOptionalObjectInput(
        map['blockingFunctions'],
        ConfigBlockingFunctions.fromMap,
      ),
      client: pulumi.decodeOptionalObjectInput(
        map['client'],
        ConfigClient.fromMap,
      ),
      mfa: pulumi.decodeOptionalObjectInput(map['mfa'], ConfigMfa.fromMap),
      monitoring: pulumi.decodeOptionalObjectInput(
        map['monitoring'],
        ConfigMonitoring.fromMap,
      ),
      multiTenant: pulumi.decodeOptionalObjectInput(
        map['multiTenant'],
        ConfigMultiTenant.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      quota: pulumi.decodeOptionalObjectInput(
        map['quota'],
        ConfigQuota.fromMap,
      ),
      signIn: pulumi.decodeOptionalObjectInput(
        map['signIn'],
        ConfigSignIn.fromMap,
      ),
      smsRegionConfig: pulumi.decodeOptionalObjectInput(
        map['smsRegionConfig'],
        ConfigSmsRegionConfig.fromMap,
      ),
    );
  }
}
