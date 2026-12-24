// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_pricing_args_doc}
/// Arguments for getPricing.
/// {@endtemplate}
/// {@macro pulumi_security_get_pricing_args_doc}
class const GetPricingArgs({
  /// name of the pricing configuration
  required final pulumi.Input<String> pricingName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> scopeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pricingName': pricingName, 'scopeId': scopeId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pricingName: pulumi.decodeInput(map['pricingName'], pulumi.decodeString),
      scopeId: pulumi.decodeInput(map['scopeId'], pulumi.decodeString),
    );
  }
}
