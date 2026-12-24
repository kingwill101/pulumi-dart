// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_group_online_store_config_security_config.dart';
import 'feature_group_online_store_config_ttl_duration.dart';

class const FeatureGroupOnlineStoreConfig({
  /// Set to `true` to disable the automatic creation of an AWS Glue table when configuring an OfflineStore.
  final pulumi.Input<bool?>? enableOnlineStore,

  /// Security config for at-rest encryption of your OnlineStore. See Security Config Below.
  final pulumi.Input<FeatureGroupOnlineStoreConfigSecurityConfig?>?
  securityConfig,

  /// Option for different tiers of low latency storage for real-time data retrieval. Valid values are `Standard`, or `InMemory`.
  final pulumi.Input<String?>? storageType,

  /// Time to live duration, where the record is hard deleted after the expiration time is reached; ExpiresAt = EventTime + TtlDuration.. See TTL Duration Below.
  final pulumi.Input<FeatureGroupOnlineStoreConfigTtlDuration?>? ttlDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableOnlineStore': ?enableOnlineStore,
      'securityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureGroupOnlineStoreConfigSecurityConfig,
            Map<String, dynamic>
          >(securityConfig, (value) => value.toMap()),
      'storageType': ?storageType,
      'ttlDuration':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureGroupOnlineStoreConfigTtlDuration,
            Map<String, dynamic>
          >(ttlDuration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableOnlineStore: pulumi.decodeOptionalInput(
        map['enableOnlineStore'],
        pulumi.decodeBool,
      ),
      securityConfig: pulumi.decodeOptionalObjectInput(
        map['securityConfig'],
        FeatureGroupOnlineStoreConfigSecurityConfig.fromMap,
      ),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
        pulumi.decodeString,
      ),
      ttlDuration: pulumi.decodeOptionalObjectInput(
        map['ttlDuration'],
        FeatureGroupOnlineStoreConfigTtlDuration.fromMap,
      ),
    );
  }
}
