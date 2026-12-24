// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_environment_config_web_server_network_access_control_allowed_ip_range.dart';

class const GetEnvironmentConfigWebServerNetworkAccessControl({
  /// A collection of allowed IP ranges with descriptions.
  required final pulumi.Input<
    List<GetEnvironmentConfigWebServerNetworkAccessControlAllowedIpRange>
  >
  allowedIpRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedIpRanges':
          pulumi.Input.mapInputValue<
            List<
              GetEnvironmentConfigWebServerNetworkAccessControlAllowedIpRange
            >,
            List<Map<String, dynamic>>
          >(
            allowedIpRanges,
            (value) =>
                pulumi.Input.encodeList<
                  GetEnvironmentConfigWebServerNetworkAccessControlAllowedIpRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedIpRanges: pulumi.decodeInput(
        map['allowedIpRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEnvironmentConfigWebServerNetworkAccessControlAllowedIpRange
              .fromMap,
        ),
      ),
    );
  }
}
