// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LocalDiskComputeBeta({
  /// Specifies the number of such disks.
  final pulumi.Input<int?>? diskCount,

  /// Specifies the size of the disk in base-2 GB.
  final pulumi.Input<int?>? diskSizeGb,

  /// Specifies the desired disk type on the node. This disk type must be a local storage type (e.g.: local-ssd). Note that for nodeTemplates, this should be the name of the disk type and not its URL.
  final pulumi.Input<String?>? diskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskCount': ?diskCount,
      'diskSizeGb': ?diskSizeGb,
      'diskType': ?diskType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskCount: pulumi.decodeOptionalInput(map['diskCount'], pulumi.decodeInt),
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeInt,
      ),
      diskType: pulumi.decodeOptionalInput(
        map['diskType'],
        pulumi.decodeString,
      ),
    );
  }
}
