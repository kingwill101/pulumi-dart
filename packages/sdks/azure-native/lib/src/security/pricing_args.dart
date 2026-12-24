// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extension.dart';

/// {@template pulumi_security_pricing_args_doc}
/// The set of arguments for Pricing.
/// {@endtemplate}
/// {@macro pulumi_security_pricing_args_doc}
class const PricingArgs({
  /// If set to "False", it allows the descendants of this scope to override the pricing configuration set on this scope (allows setting inherited="False"). If set to "True", it prevents overrides and forces this pricing configuration on all the descendants of this scope. This field is only available for subscription-level pricing.
  final pulumi.Input<dynamic>? enforce,

  /// Optional. List of extensions offered under a plan.
  final pulumi.Input<List<Extension>?>? extensions,

  /// name of the pricing configuration
  final pulumi.Input<String?>? pricingName,

  /// Indicates whether the Defender plan is enabled on the selected scope. Microsoft Defender for Cloud is provided in two pricing tiers: free and standard. The standard tier offers advanced security capabilities, while the free tier offers basic security features.
  required final pulumi.Input<dynamic> pricingTier,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> scopeId,

  /// The sub-plan selected for a Standard pricing configuration, when more than one sub-plan is available. Each sub-plan enables a set of security features. When not specified, full plan is applied. For VirtualMachines plan, available sub plans are 'P1' & 'P2', where for resource level only 'P1' sub plan is supported.
  final pulumi.Input<String?>? subPlan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enforce': ?enforce,
      'extensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<Extension>,
            List<Map<String, dynamic>>
          >(
            extensions,
            (value) => pulumi.Input.encodeList<Extension, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'pricingName': ?pricingName,
      'pricingTier': pricingTier,
      'scopeId': scopeId,
      'subPlan': ?subPlan,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enforce: pulumi.decodeOptionalInput(map['enforce'], (value) => value),
      extensions: pulumi.decodeOptionalInput(
        map['extensions'],
        (value) => pulumi.decodeObjectList(value, Extension.fromMap),
      ),
      pricingName: pulumi.decodeOptionalInput(
        map['pricingName'],
        pulumi.decodeString,
      ),
      pricingTier: pulumi.decodeInput(map['pricingTier'], (value) => value),
      scopeId: pulumi.decodeInput(map['scopeId'], pulumi.decodeString),
      subPlan: pulumi.decodeOptionalInput(map['subPlan'], pulumi.decodeString),
    );
  }
}
