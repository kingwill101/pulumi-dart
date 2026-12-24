// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZonesResultPlan({
  /// States if the subscription can be activated.
  required final pulumi.Input<bool> canSubscribe,

  /// The denomination of the customer.
  required final pulumi.Input<String> currency,

  /// If this Zone is managed by another company.
  required final pulumi.Input<bool> externallyManaged,

  /// How often the customer is billed.
  required final pulumi.Input<String> frequency,

  /// Identifier
  required final pulumi.Input<String> id,

  /// States if the subscription active.
  required final pulumi.Input<bool> isSubscribed,

  /// If the legacy discount applies to this Zone.
  required final pulumi.Input<bool> legacyDiscount,

  /// The legacy name of the plan.
  required final pulumi.Input<String> legacyId,

  /// Name of the owner.
  required final pulumi.Input<String> name,

  /// How much the customer is paying.
  required final pulumi.Input<double> price,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canSubscribe': canSubscribe,
      'currency': currency,
      'externallyManaged': externallyManaged,
      'frequency': frequency,
      'id': id,
      'isSubscribed': isSubscribed,
      'legacyDiscount': legacyDiscount,
      'legacyId': legacyId,
      'name': name,
      'price': price,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canSubscribe: pulumi.decodeInput(map['canSubscribe'], pulumi.decodeBool),
      currency: pulumi.decodeInput(map['currency'], pulumi.decodeString),
      externallyManaged: pulumi.decodeInput(
        map['externallyManaged'],
        pulumi.decodeBool,
      ),
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isSubscribed: pulumi.decodeInput(map['isSubscribed'], pulumi.decodeBool),
      legacyDiscount: pulumi.decodeInput(
        map['legacyDiscount'],
        pulumi.decodeBool,
      ),
      legacyId: pulumi.decodeInput(map['legacyId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      price: pulumi.decodeInput(map['price'], pulumi.decodeNumber),
    );
  }
}
