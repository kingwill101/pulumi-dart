// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'office365_policy_properties.dart';

/// {@template pulumi_network_virtual_appliance_site_args_doc}
/// The set of arguments for VirtualApplianceSite.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_appliance_site_args_doc}
class const VirtualApplianceSiteArgs({
  /// Address Prefix.
  final pulumi.Input<String?>? addressPrefix,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the virtual appliance site.
  final pulumi.Input<String?>? name,

  /// The name of the Network Virtual Appliance.
  required final pulumi.Input<String> networkVirtualApplianceName,

  /// Office 365 Policy.
  final pulumi.Input<Office365PolicyProperties?>? o365Policy,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the site.
  final pulumi.Input<String?>? siteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'id': ?id,
      'name': ?name,
      'networkVirtualApplianceName': networkVirtualApplianceName,
      'o365Policy':
          ?pulumi.Input.mapOptionalInputValue<
            Office365PolicyProperties,
            Map<String, dynamic>
          >(o365Policy, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'siteName': ?siteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptionalInput(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkVirtualApplianceName: pulumi.decodeInput(
        map['networkVirtualApplianceName'],
        pulumi.decodeString,
      ),
      o365Policy: pulumi.decodeOptionalObjectInput(
        map['o365Policy'],
        Office365PolicyProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeOptionalInput(
        map['siteName'],
        pulumi.decodeString,
      ),
    );
  }
}
