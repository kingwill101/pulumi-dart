// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Purchase plan configuration for platform image.
class const PlatformImagePurchasePlanResponse({
  /// Name of the purchase plan.
  required final pulumi.Input<String> planName,

  /// Product of the purchase plan.
  required final pulumi.Input<String> planProduct,

  /// Publisher of the purchase plan.
  required final pulumi.Input<String> planPublisher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'planName': planName,
      'planProduct': planProduct,
      'planPublisher': planPublisher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      planName: pulumi.decodeInput(map['planName'], pulumi.decodeString),
      planProduct: pulumi.decodeInput(map['planProduct'], pulumi.decodeString),
      planPublisher: pulumi.decodeInput(
        map['planPublisher'],
        pulumi.decodeString,
      ),
    );
  }
}
