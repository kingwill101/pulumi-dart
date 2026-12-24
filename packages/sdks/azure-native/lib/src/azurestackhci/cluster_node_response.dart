// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cluster node details.
class const ClusterNodeResponse({
  /// Number of physical cores on the cluster node.
  required final pulumi.Input<double> coreCount,

  /// Edge Hardware Center Resource Id
  required final pulumi.Input<String> ehcResourceId,

  /// Id of the node in the cluster.
  required final pulumi.Input<double> id,

  /// Most recent licensing timestamp.
  required final pulumi.Input<String> lastLicensingTimestamp,

  /// Manufacturer of the cluster node hardware.
  required final pulumi.Input<String> manufacturer,

  /// Total available memory on the cluster node (in GiB).
  required final pulumi.Input<double> memoryInGiB,

  /// Model name of the cluster node hardware.
  required final pulumi.Input<String> model,

  /// Name of the cluster node.
  required final pulumi.Input<String> name,

  /// Type of the cluster node hardware.
  required final pulumi.Input<String> nodeType,

  /// OEM activation status of the node.
  required final pulumi.Input<String> oemActivation,

  /// Display version of the operating system running on the cluster node.
  required final pulumi.Input<String> osDisplayVersion,

  /// Operating system running on the cluster node.
  required final pulumi.Input<String> osName,

  /// Version of the operating system running on the cluster node.
  required final pulumi.Input<String> osVersion,

  /// Immutable id of the cluster node.
  required final pulumi.Input<String> serialNumber,

  /// State of Windows Server Subscription.
  required final pulumi.Input<String> windowsServerSubscription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coreCount': coreCount,
      'ehcResourceId': ehcResourceId,
      'id': id,
      'lastLicensingTimestamp': lastLicensingTimestamp,
      'manufacturer': manufacturer,
      'memoryInGiB': memoryInGiB,
      'model': model,
      'name': name,
      'nodeType': nodeType,
      'oemActivation': oemActivation,
      'osDisplayVersion': osDisplayVersion,
      'osName': osName,
      'osVersion': osVersion,
      'serialNumber': serialNumber,
      'windowsServerSubscription': windowsServerSubscription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coreCount: pulumi.decodeInput(map['coreCount'], pulumi.decodeNumber),
      ehcResourceId: pulumi.decodeInput(
        map['ehcResourceId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeNumber),
      lastLicensingTimestamp: pulumi.decodeInput(
        map['lastLicensingTimestamp'],
        pulumi.decodeString,
      ),
      manufacturer: pulumi.decodeInput(
        map['manufacturer'],
        pulumi.decodeString,
      ),
      memoryInGiB: pulumi.decodeInput(map['memoryInGiB'], pulumi.decodeNumber),
      model: pulumi.decodeInput(map['model'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nodeType: pulumi.decodeInput(map['nodeType'], pulumi.decodeString),
      oemActivation: pulumi.decodeInput(
        map['oemActivation'],
        pulumi.decodeString,
      ),
      osDisplayVersion: pulumi.decodeInput(
        map['osDisplayVersion'],
        pulumi.decodeString,
      ),
      osName: pulumi.decodeInput(map['osName'], pulumi.decodeString),
      osVersion: pulumi.decodeInput(map['osVersion'], pulumi.decodeString),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      windowsServerSubscription: pulumi.decodeInput(
        map['windowsServerSubscription'],
        pulumi.decodeString,
      ),
    );
  }
}
