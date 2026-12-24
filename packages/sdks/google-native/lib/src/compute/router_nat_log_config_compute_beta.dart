// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'router_nat_log_config_filter_compute_beta.dart';

/// Configuration of logging on a NAT.
class const RouterNatLogConfigComputeBeta({
  /// Indicates whether or not to export logs. This is false by default.
  final pulumi.Input<bool?>? enable,

  /// Specify the desired filtering of logs on this NAT. If unspecified, logs are exported for all connections handled by this NAT. This option can take one of the following values: - ERRORS_ONLY: Export logs only for connection failures. - TRANSLATIONS_ONLY: Export logs only for successful connections. - ALL: Export logs for all connections, successful and unsuccessful.
  final pulumi.Input<RouterNatLogConfigFilterComputeBeta?>? filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enable': ?enable,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            RouterNatLogConfigFilterComputeBeta,
            String
          >(filter, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
      filter: pulumi.decodeEnumOptionalInput(
        map['filter'],
        RouterNatLogConfigFilterComputeBeta.fromValue,
      ),
    );
  }
}
