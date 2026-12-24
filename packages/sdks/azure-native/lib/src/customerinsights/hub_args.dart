// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hub_billing_info_format.dart';

/// {@template pulumi_customerinsights_hub_args_doc}
/// The set of arguments for Hub.
/// {@endtemplate}
/// {@macro pulumi_customerinsights_hub_args_doc}
class const HubArgs({
  /// Billing settings of the hub.
  final pulumi.Input<HubBillingInfoFormat?>? hubBillingInfo,

  /// The name of the Hub.
  final pulumi.Input<String?>? hubName,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The bit flags for enabled hub features. Bit 0 is set to 1 indicates graph is enabled, or disabled if set to 0. Bit 1 is set to 1 indicates the hub is disabled, or enabled if set to 0.
  final pulumi.Input<int?>? tenantFeatures,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hubBillingInfo':
          ?pulumi.Input.mapOptionalInputValue<
            HubBillingInfoFormat,
            Map<String, dynamic>
          >(hubBillingInfo, (value) => value.toMap()),
      'hubName': ?hubName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'tenantFeatures': ?tenantFeatures,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hubBillingInfo: pulumi.decodeOptionalObjectInput(
        map['hubBillingInfo'],
        HubBillingInfoFormat.fromMap,
      ),
      hubName: pulumi.decodeOptionalInput(map['hubName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantFeatures: pulumi.decodeOptionalInput(
        map['tenantFeatures'],
        pulumi.decodeInt,
      ),
    );
  }
}
