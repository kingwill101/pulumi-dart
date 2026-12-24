// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_sms_region_config_allow_by_default.dart';
import 'config_sms_region_config_allowlist_only.dart';

class const ConfigSmsRegionConfig({
  /// A policy of allowing SMS to every region by default and adding disallowed regions to a disallow list.
  /// Structure is documented below.
  final pulumi.Input<ConfigSmsRegionConfigAllowByDefault?>? allowByDefault,

  /// A policy of only allowing regions by explicitly adding them to an allowlist.
  /// Structure is documented below.
  final pulumi.Input<ConfigSmsRegionConfigAllowlistOnly?>? allowlistOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowByDefault':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigSmsRegionConfigAllowByDefault,
            Map<String, dynamic>
          >(allowByDefault, (value) => value.toMap()),
      'allowlistOnly':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigSmsRegionConfigAllowlistOnly,
            Map<String, dynamic>
          >(allowlistOnly, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowByDefault: pulumi.decodeOptionalObjectInput(
        map['allowByDefault'],
        ConfigSmsRegionConfigAllowByDefault.fromMap,
      ),
      allowlistOnly: pulumi.decodeOptionalObjectInput(
        map['allowlistOnly'],
        ConfigSmsRegionConfigAllowlistOnly.fromMap,
      ),
    );
  }
}
