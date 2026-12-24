// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApiShieldOperationsResultFeaturesApiRouting({
  required final pulumi.Input<String> lastUpdated,

  /// Target route.
  required final pulumi.Input<String> route,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lastUpdated': lastUpdated, 'route': route};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastUpdated: pulumi.decodeInput(map['lastUpdated'], pulumi.decodeString),
      route: pulumi.decodeInput(map['route'], pulumi.decodeString),
    );
  }
}
