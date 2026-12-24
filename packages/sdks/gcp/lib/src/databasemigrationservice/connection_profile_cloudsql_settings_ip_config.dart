// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_profile_cloudsql_settings_ip_config_authorized_network.dart';

class const ConnectionProfileCloudsqlSettingsIpConfig({
  /// The list of external networks that are allowed to connect to the instance using the IP.
  /// Structure is documented below.
  final pulumi.Input<
    List<ConnectionProfileCloudsqlSettingsIpConfigAuthorizedNetwork>?
  >?
  authorizedNetworks,

  /// Whether the instance should be assigned an IPv4 address or not.
  final pulumi.Input<bool?>? enableIpv4,

  /// The resource link for the VPC network from which the Cloud SQL instance is accessible for private IP. For example, projects/myProject/global/networks/default.
  /// This setting can be updated, but it cannot be removed after it is set.
  final pulumi.Input<String?>? privateNetwork,

  /// Whether SSL connections over IP should be enforced or not.
  final pulumi.Input<bool?>? requireSsl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizedNetworks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionProfileCloudsqlSettingsIpConfigAuthorizedNetwork>,
            List<Map<String, dynamic>>
          >(
            authorizedNetworks,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionProfileCloudsqlSettingsIpConfigAuthorizedNetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableIpv4': ?enableIpv4,
      'privateNetwork': ?privateNetwork,
      'requireSsl': ?requireSsl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizedNetworks: pulumi.decodeOptionalInput(
        map['authorizedNetworks'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectionProfileCloudsqlSettingsIpConfigAuthorizedNetwork.fromMap,
        ),
      ),
      enableIpv4: pulumi.decodeOptionalInput(
        map['enableIpv4'],
        pulumi.decodeBool,
      ),
      privateNetwork: pulumi.decodeOptionalInput(
        map['privateNetwork'],
        pulumi.decodeString,
      ),
      requireSsl: pulumi.decodeOptionalInput(
        map['requireSsl'],
        pulumi.decodeBool,
      ),
    );
  }
}
