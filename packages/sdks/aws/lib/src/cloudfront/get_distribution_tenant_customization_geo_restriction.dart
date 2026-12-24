// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDistributionTenantCustomizationGeoRestriction({
  required final pulumi.Input<List<String>> locations,
  required final pulumi.Input<String> restrictionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locations': locations,
      'restrictionType': restrictionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locations: pulumi.decodeInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      restrictionType: pulumi.decodeInput(
        map['restrictionType'],
        pulumi.decodeString,
      ),
    );
  }
}
