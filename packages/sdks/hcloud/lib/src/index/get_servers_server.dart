// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_servers_server_network.dart';

class const GetServersServer({
  required final pulumi.Input<String> backupWindow,
  required final pulumi.Input<bool> backups,
  required final pulumi.Input<String> datacenter,
  required final pulumi.Input<bool> deleteProtection,
  required final pulumi.Input<List<int>> firewallIds,
  required final pulumi.Input<int> id,
  required final pulumi.Input<String> image,
  required final pulumi.Input<String> ipv4Address,
  required final pulumi.Input<String> ipv6Address,
  required final pulumi.Input<String> ipv6Network,
  required final pulumi.Input<String> iso,
  required final pulumi.Input<Map<String, String>> labels,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> name,
  final pulumi.Input<List<GetServersServerNetwork>?>? networks,
  final pulumi.Input<int?>? placementGroupId,
  required final pulumi.Input<int> primaryDiskSize,
  required final pulumi.Input<bool> rebuildProtection,
  required final pulumi.Input<String> rescue,
  required final pulumi.Input<String> serverType,
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupWindow': backupWindow,
      'backups': backups,
      'datacenter': datacenter,
      'deleteProtection': deleteProtection,
      'firewallIds': firewallIds,
      'id': id,
      'image': image,
      'ipv4Address': ipv4Address,
      'ipv6Address': ipv6Address,
      'ipv6Network': ipv6Network,
      'iso': iso,
      'labels': labels,
      'location': location,
      'name': name,
      'networks':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetServersServerNetwork>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<
                  GetServersServerNetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'placementGroupId': ?placementGroupId,
      'primaryDiskSize': primaryDiskSize,
      'rebuildProtection': rebuildProtection,
      'rescue': rescue,
      'serverType': serverType,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupWindow: pulumi.decodeInput(
        map['backupWindow'],
        pulumi.decodeString,
      ),
      backups: pulumi.decodeInput(map['backups'], pulumi.decodeBool),
      datacenter: pulumi.decodeInput(map['datacenter'], pulumi.decodeString),
      deleteProtection: pulumi.decodeInput(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      firewallIds: pulumi.decodeInput(
        map['firewallIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      ipv4Address: pulumi.decodeInput(map['ipv4Address'], pulumi.decodeString),
      ipv6Address: pulumi.decodeInput(map['ipv6Address'], pulumi.decodeString),
      ipv6Network: pulumi.decodeInput(map['ipv6Network'], pulumi.decodeString),
      iso: pulumi.decodeInput(map['iso'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networks: pulumi.decodeOptionalInput(
        map['networks'],
        (value) =>
            pulumi.decodeObjectList(value, GetServersServerNetwork.fromMap),
      ),
      placementGroupId: pulumi.decodeOptionalInput(
        map['placementGroupId'],
        pulumi.decodeInt,
      ),
      primaryDiskSize: pulumi.decodeInput(
        map['primaryDiskSize'],
        pulumi.decodeInt,
      ),
      rebuildProtection: pulumi.decodeInput(
        map['rebuildProtection'],
        pulumi.decodeBool,
      ),
      rescue: pulumi.decodeInput(map['rescue'], pulumi.decodeString),
      serverType: pulumi.decodeInput(map['serverType'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
