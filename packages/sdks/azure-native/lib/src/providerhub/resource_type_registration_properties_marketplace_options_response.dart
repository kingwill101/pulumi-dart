// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Marketplace options.
class const ResourceTypeRegistrationPropertiesMarketplaceOptionsResponse({
  /// Add-on plan conversion allowed.
  final pulumi.Input<bool?>? addOnPlanConversionAllowed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addOnPlanConversionAllowed': ?addOnPlanConversionAllowed,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addOnPlanConversionAllowed: pulumi.decodeOptionalInput(
        map['addOnPlanConversionAllowed'],
        pulumi.decodeBool,
      ),
    );
  }
}
