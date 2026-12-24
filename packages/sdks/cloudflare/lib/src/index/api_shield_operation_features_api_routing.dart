// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiShieldOperationFeaturesApiRouting({
  final pulumi.Input<String?>? lastUpdated,

  /// Target route.
  final pulumi.Input<String?>? route,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lastUpdated': ?lastUpdated, 'route': ?route};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastUpdated: pulumi.decodeOptionalInput(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      route: pulumi.decodeOptionalInput(map['route'], pulumi.decodeString),
    );
  }
}
