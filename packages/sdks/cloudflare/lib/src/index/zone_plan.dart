// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZonePlan({
  /// States if the subscription can be activated.
  final pulumi.Input<bool?>? canSubscribe,

  /// The denomination of the customer.
  final pulumi.Input<String?>? currency,

  /// If this Zone is managed by another company.
  final pulumi.Input<bool?>? externallyManaged,

  /// How often the customer is billed.
  final pulumi.Input<String?>? frequency,

  /// Identifier
  final pulumi.Input<String?>? id,

  /// States if the subscription active.
  final pulumi.Input<bool?>? isSubscribed,

  /// If the legacy discount applies to this Zone.
  final pulumi.Input<bool?>? legacyDiscount,

  /// The legacy name of the plan.
  final pulumi.Input<String?>? legacyId,

  /// Name of the owner.
  final pulumi.Input<String?>? name,

  /// How much the customer is paying.
  final pulumi.Input<double?>? price,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canSubscribe': ?canSubscribe,
      'currency': ?currency,
      'externallyManaged': ?externallyManaged,
      'frequency': ?frequency,
      'id': ?id,
      'isSubscribed': ?isSubscribed,
      'legacyDiscount': ?legacyDiscount,
      'legacyId': ?legacyId,
      'name': ?name,
      'price': ?price,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canSubscribe: pulumi.decodeOptionalInput(
        map['canSubscribe'],
        pulumi.decodeBool,
      ),
      currency: pulumi.decodeOptionalInput(
        map['currency'],
        pulumi.decodeString,
      ),
      externallyManaged: pulumi.decodeOptionalInput(
        map['externallyManaged'],
        pulumi.decodeBool,
      ),
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isSubscribed: pulumi.decodeOptionalInput(
        map['isSubscribed'],
        pulumi.decodeBool,
      ),
      legacyDiscount: pulumi.decodeOptionalInput(
        map['legacyDiscount'],
        pulumi.decodeBool,
      ),
      legacyId: pulumi.decodeOptionalInput(
        map['legacyId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      price: pulumi.decodeOptionalInput(map['price'], pulumi.decodeNumber),
    );
  }
}
