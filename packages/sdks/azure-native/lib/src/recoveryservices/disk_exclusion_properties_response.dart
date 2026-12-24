// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DiskExclusionPropertiesResponse({
  /// List of Disks' Logical Unit Numbers (LUN) to be used for VM Protection.
  final pulumi.Input<List<int>?>? diskLunList,

  /// Flag to indicate whether DiskLunList is to be included/ excluded from backup.
  final pulumi.Input<bool?>? isInclusionList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskLunList': ?diskLunList,
      'isInclusionList': ?isInclusionList,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskLunList: pulumi.decodeOptionalInput(
        map['diskLunList'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      isInclusionList: pulumi.decodeOptionalInput(
        map['isInclusionList'],
        pulumi.decodeBool,
      ),
    );
  }
}
