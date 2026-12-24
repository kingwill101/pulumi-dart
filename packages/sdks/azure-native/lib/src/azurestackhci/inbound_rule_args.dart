// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'inbound_rule_properties.dart';

/// {@template pulumi_azurestackhci_inbound_rule_args_doc}
/// The set of arguments for InboundRule.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_inbound_rule_args_doc}
class const InboundRuleArgs({
  /// The extendedLocation of the resource.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Name of the inbound rule
  final pulumi.Input<String?>? inboundRuleName,

  /// Name of the nat gateway
  required final pulumi.Input<String> natGatewayName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<InboundRuleProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'inboundRuleName': ?inboundRuleName,
      'natGatewayName': natGatewayName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            InboundRuleProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      inboundRuleName: pulumi.decodeOptionalInput(
        map['inboundRuleName'],
        pulumi.decodeString,
      ),
      natGatewayName: pulumi.decodeInput(
        map['natGatewayName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        InboundRuleProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
