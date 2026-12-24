// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SubscriptionPricingExtension({
  /// Key/Value pairs that are required for some extensions.
  ///
  /// &gt; **Note:** If an extension is not defined, it will not be enabled.
  ///
  /// &gt; **Note:** Changing the pricing tier to `Standard` affects all resources of the given type in the subscription and could be quite costly.
  final pulumi.Input<Map<String, String>?>? additionalExtensionProperties,

  /// The name of extension.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalExtensionProperties': ?additionalExtensionProperties,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalExtensionProperties: pulumi.decodeOptionalInput(
        map['additionalExtensionProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
