// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainRuleBasedMatchingAttributeTypesSelector({
  /// The `Address` type. You can choose from `Address`, `BusinessAddress`, `MaillingAddress`, and `ShippingAddress`.
  final pulumi.Input<List<String>?>? addresses,

  /// Configures the `AttributeMatchingModel`, you can either choose `ONE_TO_ONE` or `MANY_TO_MANY`.
  required final pulumi.Input<String> attributeMatchingModel,

  /// The `Email` type. You can choose from `EmailAddress`, `BusinessEmailAddress` and `PersonalEmailAddress`.
  final pulumi.Input<List<String>?>? emailAddresses,

  /// The `PhoneNumber` type. You can choose from `PhoneNumber`, `HomePhoneNumber`, and `MobilePhoneNumber`.
  final pulumi.Input<List<String>?>? phoneNumbers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addresses': ?addresses,
      'attributeMatchingModel': attributeMatchingModel,
      'emailAddresses': ?emailAddresses,
      'phoneNumbers': ?phoneNumbers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addresses: pulumi.decodeOptionalInput(
        map['addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      attributeMatchingModel: pulumi.decodeInput(
        map['attributeMatchingModel'],
        pulumi.decodeString,
      ),
      emailAddresses: pulumi.decodeOptionalInput(
        map['emailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      phoneNumbers: pulumi.decodeOptionalInput(
        map['phoneNumbers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
