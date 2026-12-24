// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_log_config_metadata_compute_beta.dart';

/// The available logging options for a firewall rule.
class const FirewallLogConfigComputeBeta({
  /// This field denotes whether to enable logging for a particular firewall rule.
  final pulumi.Input<bool?>? enable,

  /// This field can only be specified for a particular firewall rule if logging is enabled for that rule. This field denotes whether to include or exclude metadata for firewall logs.
  final pulumi.Input<FirewallLogConfigMetadataComputeBeta?>? metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enable': ?enable,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallLogConfigMetadataComputeBeta,
            String
          >(metadata, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
      metadata: pulumi.decodeEnumOptionalInput(
        map['metadata'],
        FirewallLogConfigMetadataComputeBeta.fromValue,
      ),
    );
  }
}
