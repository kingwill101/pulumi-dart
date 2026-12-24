// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'marketplace_subscription_properties.dart';

/// {@template pulumi_machinelearningservices_marketplace_subscription_args_doc}
/// The set of arguments for MarketplaceSubscription.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_marketplace_subscription_args_doc}
class const MarketplaceSubscriptionArgs({
  /// Container name.
  final pulumi.Input<String?>? name,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<MarketplaceSubscriptionProperties> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure Machine Learning Workspace Name
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'properties':
          pulumi.Input.mapInputValue<
            MarketplaceSubscriptionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        MarketplaceSubscriptionProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
