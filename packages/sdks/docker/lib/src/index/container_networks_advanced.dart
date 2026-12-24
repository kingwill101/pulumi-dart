// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContainerNetworksAdvanced({
  /// The network aliases of the container in the specific network.
  final pulumi.Input<List<String>?>? aliases,

  /// An array of driver options for the network endpoint, e.g. `opts1=value`. This is the equivalent to repeating `--driver-opt` for `docker run`.
  final pulumi.Input<List<String>?>? driverOpts,

  /// Gateway priority for this endpoint. The endpoint with the highest priority will provide the default gateway for the container. This is the equivalent to `--gw-priority` for `docker run`.
  final pulumi.Input<int?>? gwPriority,

  /// The IPV4 address of the container in the specific network.
  final pulumi.Input<String?>? ipv4Address,

  /// The IPV6 address of the container in the specific network.
  final pulumi.Input<String?>? ipv6Address,

  /// The link-local IPs of the container in the specific network. This is the equivalent to repeating `--link-local-ip` for `docker run`.
  final pulumi.Input<List<String>?>? linkLocalIps,

  /// The MAC address of the container in the specific network.
  final pulumi.Input<String?>? macAddress,

  /// The name or id of the network to use. You can use `name` or `id` attribute from a `docker.Network` resource.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliases': ?aliases,
      'driverOpts': ?driverOpts,
      'gwPriority': ?gwPriority,
      'ipv4Address': ?ipv4Address,
      'ipv6Address': ?ipv6Address,
      'linkLocalIps': ?linkLocalIps,
      'macAddress': ?macAddress,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliases: pulumi.decodeOptionalInput(
        map['aliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      driverOpts: pulumi.decodeOptionalInput(
        map['driverOpts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gwPriority: pulumi.decodeOptionalInput(
        map['gwPriority'],
        pulumi.decodeInt,
      ),
      ipv4Address: pulumi.decodeOptionalInput(
        map['ipv4Address'],
        pulumi.decodeString,
      ),
      ipv6Address: pulumi.decodeOptionalInput(
        map['ipv6Address'],
        pulumi.decodeString,
      ),
      linkLocalIps: pulumi.decodeOptionalInput(
        map['linkLocalIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      macAddress: pulumi.decodeOptionalInput(
        map['macAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
