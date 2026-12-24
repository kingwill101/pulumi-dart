// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Product Feature
class const ProductFeature({
  /// Product feature name.
  final pulumi.Input<String?>? name,

  /// Indicates the current status of the product features.
  final pulumi.Input<dynamic>? subscriptionStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'subscriptionStatus': ?subscriptionStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      subscriptionStatus: pulumi.decodeOptionalInput(
        map['subscriptionStatus'],
        (value) => value,
      ),
    );
  }
}
