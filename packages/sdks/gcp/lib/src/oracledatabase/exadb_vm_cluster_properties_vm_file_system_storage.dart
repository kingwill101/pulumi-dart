// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExadbVmClusterPropertiesVmFileSystemStorage({
  /// The storage allocation for the exadbvmcluster per node, in gigabytes (GB).
  /// This field is used to calculate the total storage allocation for the
  /// exadbvmcluster.
  required final pulumi.Input<int> sizeInGbsPerNode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sizeInGbsPerNode': sizeInGbsPerNode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sizeInGbsPerNode: pulumi.decodeInput(
        map['sizeInGbsPerNode'],
        pulumi.decodeInt,
      ),
    );
  }
}
