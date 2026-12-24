// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_insights_analysis_return_path_component_acl_rule.dart';
import 'network_insights_analysis_return_path_component_additional_detail.dart';
import 'network_insights_analysis_return_path_component_attached_to.dart';
import 'network_insights_analysis_return_path_component_component.dart';
import 'network_insights_analysis_return_path_component_destination_vpc.dart';
import 'network_insights_analysis_return_path_component_inbound_header.dart';
import 'network_insights_analysis_return_path_component_outbound_header.dart';
import 'network_insights_analysis_return_path_component_route_table_route.dart';
import 'network_insights_analysis_return_path_component_security_group_rule.dart';
import 'network_insights_analysis_return_path_component_source_vpc.dart';
import 'network_insights_analysis_return_path_component_subnet.dart';
import 'network_insights_analysis_return_path_component_transit_gateway.dart';
import 'network_insights_analysis_return_path_component_transit_gateway_route_table_route.dart';
import 'network_insights_analysis_return_path_component_vpc.dart';

class const NetworkInsightsAnalysisReturnPathComponent({
  final pulumi.Input<List<NetworkInsightsAnalysisReturnPathComponentAclRule>?>?
  aclRules,
  final pulumi.Input<
    List<NetworkInsightsAnalysisReturnPathComponentAdditionalDetail>?
  >?
  additionalDetails,
  final pulumi.Input<
    List<NetworkInsightsAnalysisReturnPathComponentAttachedTo>?
  >?
  attachedTos,
  final pulumi.Input<
    List<NetworkInsightsAnalysisReturnPathComponentComponent>?
  >?
  components,
  final pulumi.Input<
    List<NetworkInsightsAnalysisReturnPathComponentDestinationVpc>?
  >?
  destinationVpcs,
  final pulumi.Input<
    List<NetworkInsightsAnalysisReturnPathComponentInboundHeader>?
  >?
  inboundHeaders,
  final pulumi.Input<
    List<NetworkInsightsAnalysisReturnPathComponentOutboundHeader>?
  >?
  outboundHeaders,
  final pulumi.Input<
    List<NetworkInsightsAnalysisReturnPathComponentRouteTableRoute>?
  >?
  routeTableRoutes,
  final pulumi.Input<
    List<NetworkInsightsAnalysisReturnPathComponentSecurityGroupRule>?
  >?
  securityGroupRules,
  final pulumi.Input<int?>? sequenceNumber,
  final pulumi.Input<
    List<NetworkInsightsAnalysisReturnPathComponentSourceVpc>?
  >?
  sourceVpcs,
  final pulumi.Input<List<NetworkInsightsAnalysisReturnPathComponentSubnet>?>?
  subnets,
  final pulumi.Input<
    List<
      NetworkInsightsAnalysisReturnPathComponentTransitGatewayRouteTableRoute
    >?
  >?
  transitGatewayRouteTableRoutes,
  final pulumi.Input<
    List<NetworkInsightsAnalysisReturnPathComponentTransitGateway>?
  >?
  transitGateways,
  final pulumi.Input<List<NetworkInsightsAnalysisReturnPathComponentVpc>?>?
  vpcs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aclRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisReturnPathComponentAclRule>,
            List<Map<String, dynamic>>
          >(
            aclRules,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisReturnPathComponentAclRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'additionalDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisReturnPathComponentAdditionalDetail>,
            List<Map<String, dynamic>>
          >(
            additionalDetails,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisReturnPathComponentAdditionalDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'attachedTos':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisReturnPathComponentAttachedTo>,
            List<Map<String, dynamic>>
          >(
            attachedTos,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisReturnPathComponentAttachedTo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'components':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisReturnPathComponentComponent>,
            List<Map<String, dynamic>>
          >(
            components,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisReturnPathComponentComponent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinationVpcs':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisReturnPathComponentDestinationVpc>,
            List<Map<String, dynamic>>
          >(
            destinationVpcs,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisReturnPathComponentDestinationVpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inboundHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisReturnPathComponentInboundHeader>,
            List<Map<String, dynamic>>
          >(
            inboundHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisReturnPathComponentInboundHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outboundHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisReturnPathComponentOutboundHeader>,
            List<Map<String, dynamic>>
          >(
            outboundHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisReturnPathComponentOutboundHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routeTableRoutes':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisReturnPathComponentRouteTableRoute>,
            List<Map<String, dynamic>>
          >(
            routeTableRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisReturnPathComponentRouteTableRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securityGroupRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisReturnPathComponentSecurityGroupRule>,
            List<Map<String, dynamic>>
          >(
            securityGroupRules,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisReturnPathComponentSecurityGroupRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sequenceNumber': ?sequenceNumber,
      'sourceVpcs':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisReturnPathComponentSourceVpc>,
            List<Map<String, dynamic>>
          >(
            sourceVpcs,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisReturnPathComponentSourceVpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisReturnPathComponentSubnet>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisReturnPathComponentSubnet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transitGatewayRouteTableRoutes':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              NetworkInsightsAnalysisReturnPathComponentTransitGatewayRouteTableRoute
            >,
            List<Map<String, dynamic>>
          >(
            transitGatewayRouteTableRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisReturnPathComponentTransitGatewayRouteTableRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transitGateways':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisReturnPathComponentTransitGateway>,
            List<Map<String, dynamic>>
          >(
            transitGateways,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisReturnPathComponentTransitGateway,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcs':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisReturnPathComponentVpc>,
            List<Map<String, dynamic>>
          >(
            vpcs,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisReturnPathComponentVpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aclRules: pulumi.decodeOptionalInput(
        map['aclRules'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisReturnPathComponentAclRule.fromMap,
        ),
      ),
      additionalDetails: pulumi.decodeOptionalInput(
        map['additionalDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisReturnPathComponentAdditionalDetail.fromMap,
        ),
      ),
      attachedTos: pulumi.decodeOptionalInput(
        map['attachedTos'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisReturnPathComponentAttachedTo.fromMap,
        ),
      ),
      components: pulumi.decodeOptionalInput(
        map['components'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisReturnPathComponentComponent.fromMap,
        ),
      ),
      destinationVpcs: pulumi.decodeOptionalInput(
        map['destinationVpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisReturnPathComponentDestinationVpc.fromMap,
        ),
      ),
      inboundHeaders: pulumi.decodeOptionalInput(
        map['inboundHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisReturnPathComponentInboundHeader.fromMap,
        ),
      ),
      outboundHeaders: pulumi.decodeOptionalInput(
        map['outboundHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisReturnPathComponentOutboundHeader.fromMap,
        ),
      ),
      routeTableRoutes: pulumi.decodeOptionalInput(
        map['routeTableRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisReturnPathComponentRouteTableRoute.fromMap,
        ),
      ),
      securityGroupRules: pulumi.decodeOptionalInput(
        map['securityGroupRules'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisReturnPathComponentSecurityGroupRule.fromMap,
        ),
      ),
      sequenceNumber: pulumi.decodeOptionalInput(
        map['sequenceNumber'],
        pulumi.decodeInt,
      ),
      sourceVpcs: pulumi.decodeOptionalInput(
        map['sourceVpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisReturnPathComponentSourceVpc.fromMap,
        ),
      ),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisReturnPathComponentSubnet.fromMap,
        ),
      ),
      transitGatewayRouteTableRoutes: pulumi.decodeOptionalInput(
        map['transitGatewayRouteTableRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisReturnPathComponentTransitGatewayRouteTableRoute
              .fromMap,
        ),
      ),
      transitGateways: pulumi.decodeOptionalInput(
        map['transitGateways'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisReturnPathComponentTransitGateway.fromMap,
        ),
      ),
      vpcs: pulumi.decodeOptionalInput(
        map['vpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisReturnPathComponentVpc.fromMap,
        ),
      ),
    );
  }
}
