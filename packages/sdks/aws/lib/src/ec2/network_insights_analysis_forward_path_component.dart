// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_insights_analysis_forward_path_component_acl_rule.dart';
import 'network_insights_analysis_forward_path_component_additional_detail.dart';
import 'network_insights_analysis_forward_path_component_attached_to.dart';
import 'network_insights_analysis_forward_path_component_component.dart';
import 'network_insights_analysis_forward_path_component_destination_vpc.dart';
import 'network_insights_analysis_forward_path_component_inbound_header.dart';
import 'network_insights_analysis_forward_path_component_outbound_header.dart';
import 'network_insights_analysis_forward_path_component_route_table_route.dart';
import 'network_insights_analysis_forward_path_component_security_group_rule.dart';
import 'network_insights_analysis_forward_path_component_source_vpc.dart';
import 'network_insights_analysis_forward_path_component_subnet.dart';
import 'network_insights_analysis_forward_path_component_transit_gateway.dart';
import 'network_insights_analysis_forward_path_component_transit_gateway_route_table_route.dart';
import 'network_insights_analysis_forward_path_component_vpc.dart';

class const NetworkInsightsAnalysisForwardPathComponent({
  final pulumi.Input<List<NetworkInsightsAnalysisForwardPathComponentAclRule>?>?
  aclRules,
  final pulumi.Input<
    List<NetworkInsightsAnalysisForwardPathComponentAdditionalDetail>?
  >?
  additionalDetails,
  final pulumi.Input<
    List<NetworkInsightsAnalysisForwardPathComponentAttachedTo>?
  >?
  attachedTos,
  final pulumi.Input<
    List<NetworkInsightsAnalysisForwardPathComponentComponent>?
  >?
  components,
  final pulumi.Input<
    List<NetworkInsightsAnalysisForwardPathComponentDestinationVpc>?
  >?
  destinationVpcs,
  final pulumi.Input<
    List<NetworkInsightsAnalysisForwardPathComponentInboundHeader>?
  >?
  inboundHeaders,
  final pulumi.Input<
    List<NetworkInsightsAnalysisForwardPathComponentOutboundHeader>?
  >?
  outboundHeaders,
  final pulumi.Input<
    List<NetworkInsightsAnalysisForwardPathComponentRouteTableRoute>?
  >?
  routeTableRoutes,
  final pulumi.Input<
    List<NetworkInsightsAnalysisForwardPathComponentSecurityGroupRule>?
  >?
  securityGroupRules,
  final pulumi.Input<int?>? sequenceNumber,
  final pulumi.Input<
    List<NetworkInsightsAnalysisForwardPathComponentSourceVpc>?
  >?
  sourceVpcs,
  final pulumi.Input<List<NetworkInsightsAnalysisForwardPathComponentSubnet>?>?
  subnets,
  final pulumi.Input<
    List<
      NetworkInsightsAnalysisForwardPathComponentTransitGatewayRouteTableRoute
    >?
  >?
  transitGatewayRouteTableRoutes,
  final pulumi.Input<
    List<NetworkInsightsAnalysisForwardPathComponentTransitGateway>?
  >?
  transitGateways,
  final pulumi.Input<List<NetworkInsightsAnalysisForwardPathComponentVpc>?>?
  vpcs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aclRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisForwardPathComponentAclRule>,
            List<Map<String, dynamic>>
          >(
            aclRules,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisForwardPathComponentAclRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'additionalDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisForwardPathComponentAdditionalDetail>,
            List<Map<String, dynamic>>
          >(
            additionalDetails,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisForwardPathComponentAdditionalDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'attachedTos':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisForwardPathComponentAttachedTo>,
            List<Map<String, dynamic>>
          >(
            attachedTos,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisForwardPathComponentAttachedTo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'components':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisForwardPathComponentComponent>,
            List<Map<String, dynamic>>
          >(
            components,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisForwardPathComponentComponent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinationVpcs':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisForwardPathComponentDestinationVpc>,
            List<Map<String, dynamic>>
          >(
            destinationVpcs,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisForwardPathComponentDestinationVpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inboundHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisForwardPathComponentInboundHeader>,
            List<Map<String, dynamic>>
          >(
            inboundHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisForwardPathComponentInboundHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outboundHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisForwardPathComponentOutboundHeader>,
            List<Map<String, dynamic>>
          >(
            outboundHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisForwardPathComponentOutboundHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routeTableRoutes':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisForwardPathComponentRouteTableRoute>,
            List<Map<String, dynamic>>
          >(
            routeTableRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisForwardPathComponentRouteTableRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securityGroupRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisForwardPathComponentSecurityGroupRule>,
            List<Map<String, dynamic>>
          >(
            securityGroupRules,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisForwardPathComponentSecurityGroupRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sequenceNumber': ?sequenceNumber,
      'sourceVpcs':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisForwardPathComponentSourceVpc>,
            List<Map<String, dynamic>>
          >(
            sourceVpcs,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisForwardPathComponentSourceVpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisForwardPathComponentSubnet>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisForwardPathComponentSubnet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transitGatewayRouteTableRoutes':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              NetworkInsightsAnalysisForwardPathComponentTransitGatewayRouteTableRoute
            >,
            List<Map<String, dynamic>>
          >(
            transitGatewayRouteTableRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisForwardPathComponentTransitGatewayRouteTableRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transitGateways':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisForwardPathComponentTransitGateway>,
            List<Map<String, dynamic>>
          >(
            transitGateways,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisForwardPathComponentTransitGateway,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcs':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisForwardPathComponentVpc>,
            List<Map<String, dynamic>>
          >(
            vpcs,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisForwardPathComponentVpc,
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
          NetworkInsightsAnalysisForwardPathComponentAclRule.fromMap,
        ),
      ),
      additionalDetails: pulumi.decodeOptionalInput(
        map['additionalDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisForwardPathComponentAdditionalDetail.fromMap,
        ),
      ),
      attachedTos: pulumi.decodeOptionalInput(
        map['attachedTos'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisForwardPathComponentAttachedTo.fromMap,
        ),
      ),
      components: pulumi.decodeOptionalInput(
        map['components'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisForwardPathComponentComponent.fromMap,
        ),
      ),
      destinationVpcs: pulumi.decodeOptionalInput(
        map['destinationVpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisForwardPathComponentDestinationVpc.fromMap,
        ),
      ),
      inboundHeaders: pulumi.decodeOptionalInput(
        map['inboundHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisForwardPathComponentInboundHeader.fromMap,
        ),
      ),
      outboundHeaders: pulumi.decodeOptionalInput(
        map['outboundHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisForwardPathComponentOutboundHeader.fromMap,
        ),
      ),
      routeTableRoutes: pulumi.decodeOptionalInput(
        map['routeTableRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisForwardPathComponentRouteTableRoute.fromMap,
        ),
      ),
      securityGroupRules: pulumi.decodeOptionalInput(
        map['securityGroupRules'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisForwardPathComponentSecurityGroupRule.fromMap,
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
          NetworkInsightsAnalysisForwardPathComponentSourceVpc.fromMap,
        ),
      ),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisForwardPathComponentSubnet.fromMap,
        ),
      ),
      transitGatewayRouteTableRoutes: pulumi.decodeOptionalInput(
        map['transitGatewayRouteTableRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisForwardPathComponentTransitGatewayRouteTableRoute
              .fromMap,
        ),
      ),
      transitGateways: pulumi.decodeOptionalInput(
        map['transitGateways'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisForwardPathComponentTransitGateway.fromMap,
        ),
      ),
      vpcs: pulumi.decodeOptionalInput(
        map['vpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisForwardPathComponentVpc.fromMap,
        ),
      ),
    );
  }
}
