// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_settings_cookie_synchronization_configuration_allowlist.dart';
import 'user_settings_cookie_synchronization_configuration_blocklist.dart';

class const UserSettingsCookieSynchronizationConfiguration({
  /// List of cookie specifications that are allowed to be synchronized to the remote browser. See `allowlist` Block below.
  final pulumi.Input<
    List<UserSettingsCookieSynchronizationConfigurationAllowlist>?
  >?
  allowlists,

  /// List of cookie specifications that are blocked from being synchronized to the remote browser. See `blocklist` Block below.
  final pulumi.Input<
    List<UserSettingsCookieSynchronizationConfigurationBlocklist>?
  >?
  blocklists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowlists':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserSettingsCookieSynchronizationConfigurationAllowlist>,
            List<Map<String, dynamic>>
          >(
            allowlists,
            (value) =>
                pulumi.Input.encodeList<
                  UserSettingsCookieSynchronizationConfigurationAllowlist,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'blocklists':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserSettingsCookieSynchronizationConfigurationBlocklist>,
            List<Map<String, dynamic>>
          >(
            blocklists,
            (value) =>
                pulumi.Input.encodeList<
                  UserSettingsCookieSynchronizationConfigurationBlocklist,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowlists: pulumi.decodeOptionalInput(
        map['allowlists'],
        (value) => pulumi.decodeObjectList(
          value,
          UserSettingsCookieSynchronizationConfigurationAllowlist.fromMap,
        ),
      ),
      blocklists: pulumi.decodeOptionalInput(
        map['blocklists'],
        (value) => pulumi.decodeObjectList(
          value,
          UserSettingsCookieSynchronizationConfigurationBlocklist.fromMap,
        ),
      ),
    );
  }
}
