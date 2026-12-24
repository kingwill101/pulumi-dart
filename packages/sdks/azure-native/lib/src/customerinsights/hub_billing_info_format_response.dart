// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Hub billing info.
class const HubBillingInfoFormatResponse({
  /// The maximum number of units can be used.  One unit is 10,000 Profiles and 100,000 Interactions.
  final pulumi.Input<int?>? maxUnits,

  /// The minimum number of units will be billed. One unit is 10,000 Profiles and 100,000 Interactions.
  final pulumi.Input<int?>? minUnits,

  /// The sku name.
  final pulumi.Input<String?>? skuName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxUnits': ?maxUnits,
      'minUnits': ?minUnits,
      'skuName': ?skuName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxUnits: pulumi.decodeOptionalInput(map['maxUnits'], pulumi.decodeInt),
      minUnits: pulumi.decodeOptionalInput(map['minUnits'], pulumi.decodeInt),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
    );
  }
}
