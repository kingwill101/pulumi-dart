// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_pricing_extension.dart';

/// {@template pulumi_securitycenter_subscription_pricing_subscription_pricing_args_doc}
/// The set of arguments for SubscriptionPricing.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_subscription_pricing_subscription_pricing_args_doc}
class const SubscriptionPricingArgs({
  /// One or more `extension` blocks as defined below.
  final pulumi.Input<List<SubscriptionPricingExtension>?>? extensions,

  /// The resource type this setting affects. Possible values are `AI`, `Api`, `AppServices`, `ContainerRegistry`, `KeyVaults`, `KubernetesService`, `SqlServers`, `SqlServerVirtualMachines`, `StorageAccounts`, `VirtualMachines`, `Arm`, `Dns`, `OpenSourceRelationalDatabases`, `Containers`, `CosmosDbs` and `CloudPosture`. Defaults to `VirtualMachines`
  final pulumi.Input<String?>? resourceType,

  /// Resource type pricing subplan. Contact your MSFT representative for possible values. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? subplan,

  /// The pricing tier to use. Possible values are `Free` and `Standard`.
  required final pulumi.Input<String> tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriptionPricingExtension>,
            List<Map<String, dynamic>>
          >(
            extensions,
            (value) =>
                pulumi.Input.encodeList<
                  SubscriptionPricingExtension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceType': ?resourceType,
      'subplan': ?subplan,
      'tier': tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extensions: pulumi.decodeOptionalInput(
        map['extensions'],
        (value) => pulumi.decodeObjectList(
          value,
          SubscriptionPricingExtension.fromMap,
        ),
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      subplan: pulumi.decodeOptionalInput(map['subplan'], pulumi.decodeString),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
    );
  }
}
