// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_event_config_auth_provider.dart';
import 'api_event_config_connection_auth_mode.dart';
import 'api_event_config_default_publish_auth_mode.dart';
import 'api_event_config_default_subscribe_auth_mode.dart';
import 'api_event_config_log_config.dart';

class const ApiEventConfig({
  /// List of authentication providers. See `event_config.auth_provider` Block below.
  required final pulumi.Input<List<ApiEventConfigAuthProvider>> authProviders,

  /// List of authentication modes for connections. See `event_config.connection_auth_mode` Block below.
  required final pulumi.Input<List<ApiEventConfigConnectionAuthMode>>
  connectionAuthModes,

  /// List of default authentication modes for publishing. See `event_config.default_publish_auth_mode` Block below.
  required final pulumi.Input<List<ApiEventConfigDefaultPublishAuthMode>>
  defaultPublishAuthModes,

  /// List of default authentication modes for subscribing. See `event_config.default_subscribe_auth_mode` Block below.
  required final pulumi.Input<List<ApiEventConfigDefaultSubscribeAuthMode>>
  defaultSubscribeAuthModes,

  /// Logging configuration. See `logConfig` Block below.
  final pulumi.Input<ApiEventConfigLogConfig?>? logConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authProviders':
          pulumi.Input.mapInputValue<
            List<ApiEventConfigAuthProvider>,
            List<Map<String, dynamic>>
          >(
            authProviders,
            (value) =>
                pulumi.Input.encodeList<
                  ApiEventConfigAuthProvider,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connectionAuthModes':
          pulumi.Input.mapInputValue<
            List<ApiEventConfigConnectionAuthMode>,
            List<Map<String, dynamic>>
          >(
            connectionAuthModes,
            (value) =>
                pulumi.Input.encodeList<
                  ApiEventConfigConnectionAuthMode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultPublishAuthModes':
          pulumi.Input.mapInputValue<
            List<ApiEventConfigDefaultPublishAuthMode>,
            List<Map<String, dynamic>>
          >(
            defaultPublishAuthModes,
            (value) =>
                pulumi.Input.encodeList<
                  ApiEventConfigDefaultPublishAuthMode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultSubscribeAuthModes':
          pulumi.Input.mapInputValue<
            List<ApiEventConfigDefaultSubscribeAuthMode>,
            List<Map<String, dynamic>>
          >(
            defaultSubscribeAuthModes,
            (value) =>
                pulumi.Input.encodeList<
                  ApiEventConfigDefaultSubscribeAuthMode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ApiEventConfigLogConfig,
            Map<String, dynamic>
          >(logConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authProviders: pulumi.decodeInput(
        map['authProviders'],
        (value) =>
            pulumi.decodeObjectList(value, ApiEventConfigAuthProvider.fromMap),
      ),
      connectionAuthModes: pulumi.decodeInput(
        map['connectionAuthModes'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiEventConfigConnectionAuthMode.fromMap,
        ),
      ),
      defaultPublishAuthModes: pulumi.decodeInput(
        map['defaultPublishAuthModes'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiEventConfigDefaultPublishAuthMode.fromMap,
        ),
      ),
      defaultSubscribeAuthModes: pulumi.decodeInput(
        map['defaultSubscribeAuthModes'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiEventConfigDefaultSubscribeAuthMode.fromMap,
        ),
      ),
      logConfig: pulumi.decodeOptionalObjectInput(
        map['logConfig'],
        ApiEventConfigLogConfig.fromMap,
      ),
    );
  }
}
