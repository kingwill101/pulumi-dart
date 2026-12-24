// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Availability information of a product system.
class const AvailabilityInformationResponse({
  /// Current availability stage of the product.
  required final pulumi.Input<String> availabilityStage,

  /// Reason why the product is disabled.
  required final pulumi.Input<String> disabledReason,

  /// Message for why the product is disabled.
  required final pulumi.Input<String> disabledReasonMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityStage': availabilityStage,
      'disabledReason': disabledReason,
      'disabledReasonMessage': disabledReasonMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityStage: pulumi.decodeInput(
        map['availabilityStage'],
        pulumi.decodeString,
      ),
      disabledReason: pulumi.decodeInput(
        map['disabledReason'],
        pulumi.decodeString,
      ),
      disabledReasonMessage: pulumi.decodeInput(
        map['disabledReasonMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
