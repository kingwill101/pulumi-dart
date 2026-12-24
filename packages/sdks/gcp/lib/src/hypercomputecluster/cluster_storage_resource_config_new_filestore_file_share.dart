// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterStorageResourceConfigNewFilestoreFileShare({
  /// Size of the filestore in GB. Must be between 1024 and 102400, and must meet
  /// scalability requirements described at
  /// https://cloud.google.com/filestore/docs/service-tiers.
  required final pulumi.Input<String> capacityGb,

  /// Filestore share location
  required final pulumi.Input<String> fileShare,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'capacityGb': capacityGb, 'fileShare': fileShare};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityGb: pulumi.decodeInput(map['capacityGb'], pulumi.decodeString),
      fileShare: pulumi.decodeInput(map['fileShare'], pulumi.decodeString),
    );
  }
}
