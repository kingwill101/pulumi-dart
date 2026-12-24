// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_config_web_server_network_access_control_allowed_ip_range.dart';

class const EnvironmentConfigWebServerNetworkAccessControl({
  /// A collection of allowed IP ranges with descriptions.
  final pulumi.Input<
    List<EnvironmentConfigWebServerNetworkAccessControlAllowedIpRange>?
  >?
  allowedIpRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedIpRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentConfigWebServerNetworkAccessControlAllowedIpRange>,
            List<Map<String, dynamic>>
          >(
            allowedIpRanges,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentConfigWebServerNetworkAccessControlAllowedIpRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedIpRanges: pulumi.decodeOptionalInput(
        map['allowedIpRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          EnvironmentConfigWebServerNetworkAccessControlAllowedIpRange.fromMap,
        ),
      ),
    );
  }
}
