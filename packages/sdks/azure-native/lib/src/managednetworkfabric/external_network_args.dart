// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_route_policy.dart';
import 'external_network_properties_option_aproperties.dart';
import 'import_route_policy.dart';
import 'l3_option_bproperties.dart';

/// {@template pulumi_managednetworkfabric_external_network_args_doc}
/// The set of arguments for ExternalNetwork.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_external_network_args_doc}
class const ExternalNetworkArgs({
  /// Switch configuration description.
  final pulumi.Input<String?>? annotation,

  /// Export Route Policy either IPv4 or IPv6.
  final pulumi.Input<ExportRoutePolicy?>? exportRoutePolicy,

  /// ARM Resource ID of the RoutePolicy. This is used for the backward compatibility.
  final pulumi.Input<String?>? exportRoutePolicyId,

  /// Name of the External Network.
  final pulumi.Input<String?>? externalNetworkName,

  /// Import Route Policy either IPv4 or IPv6.
  final pulumi.Input<ImportRoutePolicy?>? importRoutePolicy,

  /// ARM Resource ID of the RoutePolicy. This is used for the backward compatibility.
  final pulumi.Input<String?>? importRoutePolicyId,

  /// Name of the L3 Isolation Domain.
  required final pulumi.Input<String> l3IsolationDomainName,

  /// ARM Resource ID of the networkToNetworkInterconnectId of the ExternalNetwork resource.
  final pulumi.Input<String?>? networkToNetworkInterconnectId,

  /// option A properties object
  final pulumi.Input<ExternalNetworkPropertiesOptionAProperties?>?
  optionAProperties,

  /// option B properties object
  final pulumi.Input<L3OptionBProperties?>? optionBProperties,

  /// Peering option list.
  required final pulumi.Input<dynamic> peeringOption,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotation': ?annotation,
      'exportRoutePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ExportRoutePolicy,
            Map<String, dynamic>
          >(exportRoutePolicy, (value) => value.toMap()),
      'exportRoutePolicyId': ?exportRoutePolicyId,
      'externalNetworkName': ?externalNetworkName,
      'importRoutePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ImportRoutePolicy,
            Map<String, dynamic>
          >(importRoutePolicy, (value) => value.toMap()),
      'importRoutePolicyId': ?importRoutePolicyId,
      'l3IsolationDomainName': l3IsolationDomainName,
      'networkToNetworkInterconnectId': ?networkToNetworkInterconnectId,
      'optionAProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ExternalNetworkPropertiesOptionAProperties,
            Map<String, dynamic>
          >(optionAProperties, (value) => value.toMap()),
      'optionBProperties':
          ?pulumi.Input.mapOptionalInputValue<
            L3OptionBProperties,
            Map<String, dynamic>
          >(optionBProperties, (value) => value.toMap()),
      'peeringOption': peeringOption,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      exportRoutePolicy: pulumi.decodeOptionalObjectInput(
        map['exportRoutePolicy'],
        ExportRoutePolicy.fromMap,
      ),
      exportRoutePolicyId: pulumi.decodeOptionalInput(
        map['exportRoutePolicyId'],
        pulumi.decodeString,
      ),
      externalNetworkName: pulumi.decodeOptionalInput(
        map['externalNetworkName'],
        pulumi.decodeString,
      ),
      importRoutePolicy: pulumi.decodeOptionalObjectInput(
        map['importRoutePolicy'],
        ImportRoutePolicy.fromMap,
      ),
      importRoutePolicyId: pulumi.decodeOptionalInput(
        map['importRoutePolicyId'],
        pulumi.decodeString,
      ),
      l3IsolationDomainName: pulumi.decodeInput(
        map['l3IsolationDomainName'],
        pulumi.decodeString,
      ),
      networkToNetworkInterconnectId: pulumi.decodeOptionalInput(
        map['networkToNetworkInterconnectId'],
        pulumi.decodeString,
      ),
      optionAProperties: pulumi.decodeOptionalObjectInput(
        map['optionAProperties'],
        ExternalNetworkPropertiesOptionAProperties.fromMap,
      ),
      optionBProperties: pulumi.decodeOptionalObjectInput(
        map['optionBProperties'],
        L3OptionBProperties.fromMap,
      ),
      peeringOption: pulumi.decodeInput(map['peeringOption'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
