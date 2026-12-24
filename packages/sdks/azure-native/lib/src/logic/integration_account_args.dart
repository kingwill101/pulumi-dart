// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_account_sku.dart';
import 'resource_reference.dart';

/// {@template pulumi_logic_integration_account_args_doc}
/// The set of arguments for IntegrationAccount.
/// {@endtemplate}
/// {@macro pulumi_logic_integration_account_args_doc}
class const IntegrationAccountArgs({
  /// The integration account name.
  final pulumi.Input<String?>? integrationAccountName,

  /// The integration service environment.
  final pulumi.Input<ResourceReference?>? integrationServiceEnvironment,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The sku.
  final pulumi.Input<IntegrationAccountSku?>? sku,

  /// The workflow state.
  final pulumi.Input<dynamic>? state,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integrationAccountName': ?integrationAccountName,
      'integrationServiceEnvironment':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceReference,
            Map<String, dynamic>
          >(integrationServiceEnvironment, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationAccountSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'state': ?state,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integrationAccountName: pulumi.decodeOptionalInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      integrationServiceEnvironment: pulumi.decodeOptionalObjectInput(
        map['integrationServiceEnvironment'],
        ResourceReference.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        IntegrationAccountSku.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
