// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extension_response.dart';
import 'system_data_response.dart';

/// Result data returned by getPricing.
class const GetPricingResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Optional. True if the plan is deprecated. If there are replacing plans they will appear in `replacedBy` property
  final bool? deprecated,

  /// Optional. If `pricingTier` is `Standard` then this property holds the date of the last time the `pricingTier` was set to `Standard`, when available (e.g 2023-03-01T12:42:42.1921106Z).
  final String? enablementTime,

  /// If set to "False", it allows the descendants of this scope to override the pricing configuration set on this scope (allows setting inherited="False"). If set to "True", it prevents overrides and forces this pricing configuration on all the descendants of this scope. This field is only available for subscription-level pricing.
  final String? enforce,

  /// Optional. List of extensions offered under a plan.
  final List<ExtensionResponse>? extensions,

  /// The duration left for the subscriptions free trial period - in ISO 8601 format (e.g. P3Y6M4DT12H30M5S).
  final String? freeTrialRemainingTime,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// "inherited" = "True" indicates that the current scope inherits its pricing configuration from its parent. The ID of the parent scope that provides the inherited configuration is displayed in the "inheritedFrom" field. On the other hand, "inherited" = "False" indicates that the current scope has its own pricing configuration explicitly set, and does not inherit from its parent. This field is read only and available only for resource-level pricing.
  final String? inherited,

  /// The id of the scope inherited from. "Null" if not inherited. This field is only available for resource-level pricing.
  final String? inheritedFrom,

  /// The name of the resource
  final String? name,

  /// Indicates whether the Defender plan is enabled on the selected scope. Microsoft Defender for Cloud is provided in two pricing tiers: free and standard. The standard tier offers advanced security capabilities, while the free tier offers basic security features.
  final String? pricingTier,

  /// Optional. List of plans that replace this plan. This property exists only if this plan is deprecated.
  final List<String>? replacedBy,

  /// This field is available for subscription-level only, and reflects the coverage status of the resources under the subscription. Please note: The "pricingTier" field reflects the plan status of the subscription. However, since the plan status can also be defined at the resource level, there might be misalignment between the subscription's plan status and the resource status. This field helps indicate the coverage status of the resources.
  final String? resourcesCoverageStatus,

  /// The sub-plan selected for a Standard pricing configuration, when more than one sub-plan is available. Each sub-plan enables a set of security features. When not specified, full plan is applied. For VirtualMachines plan, available sub plans are 'P1' & 'P2', where for resource level only 'P1' sub plan is supported.
  final String? subPlan,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'deprecated': ?deprecated,
      'enablementTime': ?enablementTime,
      'enforce': ?enforce,
      'extensions': ?switch (extensions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ExtensionResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'freeTrialRemainingTime': ?freeTrialRemainingTime,
      'id': ?id,
      'inherited': ?inherited,
      'inheritedFrom': ?inheritedFrom,
      'name': ?name,
      'pricingTier': ?pricingTier,
      'replacedBy': ?replacedBy,
      'resourcesCoverageStatus': ?resourcesCoverageStatus,
      'subPlan': ?subPlan,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      deprecated: pulumi.decodeOptional(map['deprecated'], pulumi.decodeBool),
      enablementTime: pulumi.decodeOptional(
        map['enablementTime'],
        pulumi.decodeString,
      ),
      enforce: pulumi.decodeOptional(map['enforce'], pulumi.decodeString),
      extensions: pulumi.decodeOptional(
        map['extensions'],
        (value) => pulumi.decodeObjectList(value, ExtensionResponse.fromMap),
      ),
      freeTrialRemainingTime: pulumi.decodeOptional(
        map['freeTrialRemainingTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inherited: pulumi.decodeOptional(map['inherited'], pulumi.decodeString),
      inheritedFrom: pulumi.decodeOptional(
        map['inheritedFrom'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pricingTier: pulumi.decodeOptional(
        map['pricingTier'],
        pulumi.decodeString,
      ),
      replacedBy: pulumi.decodeOptional(
        map['replacedBy'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourcesCoverageStatus: pulumi.decodeOptional(
        map['resourcesCoverageStatus'],
        pulumi.decodeString,
      ),
      subPlan: pulumi.decodeOptional(map['subPlan'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
