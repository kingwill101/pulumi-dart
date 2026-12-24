// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getLocalDisk.
class const GetLocalDiskResult({
  /// Disk identifierE.g., `pci-0000:03:00.0-scsi-0:0:0:0`
  final String? diskId,
  final String? diskNode,
  final String? diskPath,
  final String? gatewayArn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskId': ?diskId,
      'diskNode': ?diskNode,
      'diskPath': ?diskPath,
      'gatewayArn': ?gatewayArn,
      'id': ?id,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskId: pulumi.decodeOptional(map['diskId'], pulumi.decodeString),
      diskNode: pulumi.decodeOptional(map['diskNode'], pulumi.decodeString),
      diskPath: pulumi.decodeOptional(map['diskPath'], pulumi.decodeString),
      gatewayArn: pulumi.decodeOptional(map['gatewayArn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
