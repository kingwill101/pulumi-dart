// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the disk exclusion properties for virtual machine backup.
class const DiskExclusionPropertiesResponse({
  /// List of Disks' Logical Unit Numbers (LUN) to be used for VM Protection.
  required final pulumi.Input<List<int>> diskLunList,

  /// Flag to indicate whether DiskLunList is to be included/ excluded from backup.
  required final pulumi.Input<bool> isInclusionList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskLunList': diskLunList,
      'isInclusionList': isInclusionList,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskLunList: pulumi.decodeInput(
        map['diskLunList'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      isInclusionList: pulumi.decodeInput(
        map['isInclusionList'],
        pulumi.decodeBool,
      ),
    );
  }
}
