// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionsRegion({
  /// The Region code of a given Region
  required final pulumi.Input<String> regionName,

  /// The opt-in status of the region. Possible values are `ENABLED`, `ENABLING`, `DISABLING`, `DISABLED`, and `ENABLED_BY_DEFAULT`.
  required final pulumi.Input<String> regionOptStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'regionName': regionName,
      'regionOptStatus': regionOptStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regionName: pulumi.decodeInput(map['regionName'], pulumi.decodeString),
      regionOptStatus: pulumi.decodeInput(
        map['regionOptStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
