// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppServicePlanSku({
  /// Specifies the number of workers associated with this App Service Plan.
  required final pulumi.Input<int> capacity,

  /// Specifies the plan's instance size.
  required final pulumi.Input<String> size,

  /// Specifies the plan's pricing tier.
  required final pulumi.Input<String> tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'capacity': capacity, 'size': size, 'tier': tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeInput(map['capacity'], pulumi.decodeInt),
      size: pulumi.decodeInput(map['size'], pulumi.decodeString),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
    );
  }
}
