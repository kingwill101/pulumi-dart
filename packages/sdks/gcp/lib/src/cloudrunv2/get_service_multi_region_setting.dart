// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceMultiRegionSetting({
  /// System-generated unique id for the multi-region Service.
  required final pulumi.Input<String> multiRegionId,

  /// The list of regions to deploy the multi-region Service.
  required final pulumi.Input<List<String>> regions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'multiRegionId': multiRegionId,
      'regions': regions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      multiRegionId: pulumi.decodeInput(
        map['multiRegionId'],
        pulumi.decodeString,
      ),
      regions: pulumi.decodeInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
