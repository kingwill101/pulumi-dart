// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_dns_host_hostname.dart';

class const NetworkDnsHost({
  /// Configures the hostname settings for DNS, specifying how hosts within the network are identified.
  final pulumi.Input<List<NetworkDnsHostHostname>?>? hostnames,

  /// Sets the IP address of the host for DNS resolution.
  required final pulumi.Input<String> ip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostnames':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkDnsHostHostname>,
            List<Map<String, dynamic>>
          >(
            hostnames,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkDnsHostHostname,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ip': ip,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostnames: pulumi.decodeOptionalInput(
        map['hostnames'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkDnsHostHostname.fromMap),
      ),
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
    );
  }
}
