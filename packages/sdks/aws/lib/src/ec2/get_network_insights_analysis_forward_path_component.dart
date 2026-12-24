// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_insights_analysis_forward_path_component_acl_rule.dart';
import 'get_network_insights_analysis_forward_path_component_additional_detail.dart';
import 'get_network_insights_analysis_forward_path_component_attached_to.dart';
import 'get_network_insights_analysis_forward_path_component_component.dart';
import 'get_network_insights_analysis_forward_path_component_destination_vpc.dart';
import 'get_network_insights_analysis_forward_path_component_inbound_header.dart';
import 'get_network_insights_analysis_forward_path_component_outbound_header.dart';
import 'get_network_insights_analysis_forward_path_component_route_table_route.dart';
import 'get_network_insights_analysis_forward_path_component_security_group_rule.dart';
import 'get_network_insights_analysis_forward_path_component_source_vpc.dart';
import 'get_network_insights_analysis_forward_path_component_subnet.dart';
import 'get_network_insights_analysis_forward_path_component_transit_gateway.dart';
import 'get_network_insights_analysis_forward_path_component_transit_gateway_route_table_route.dart';
import 'get_network_insights_analysis_forward_path_component_vpc.dart';

class const GetNetworkInsightsAnalysisForwardPathComponent({
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisForwardPathComponentAclRule>
  >
  aclRules,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisForwardPathComponentAdditionalDetail>
  >
  additionalDetails,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisForwardPathComponentAttachedTo>
  >
  attachedTos,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisForwardPathComponentComponent>
  >
  components,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisForwardPathComponentDestinationVpc>
  >
  destinationVpcs,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisForwardPathComponentInboundHeader>
  >
  inboundHeaders,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisForwardPathComponentOutboundHeader>
  >
  outboundHeaders,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisForwardPathComponentRouteTableRoute>
  >
  routeTableRoutes,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisForwardPathComponentSecurityGroupRule>
  >
  securityGroupRules,
  required final pulumi.Input<int> sequenceNumber,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisForwardPathComponentSourceVpc>
  >
  sourceVpcs,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisForwardPathComponentSubnet>
  >
  subnets,
  required final pulumi.Input<
    List<
      GetNetworkInsightsAnalysisForwardPathComponentTransitGatewayRouteTableRoute
    >
  >
  transitGatewayRouteTableRoutes,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisForwardPathComponentTransitGateway>
  >
  transitGateways,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisForwardPathComponentVpc>
  >
  vpcs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aclRules':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisForwardPathComponentAclRule>,
            List<Map<String, dynamic>>
          >(
            aclRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisForwardPathComponentAclRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'additionalDetails':
          pulumi.Input.mapInputValue<
            List<
              GetNetworkInsightsAnalysisForwardPathComponentAdditionalDetail
            >,
            List<Map<String, dynamic>>
          >(
            additionalDetails,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisForwardPathComponentAdditionalDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'attachedTos':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisForwardPathComponentAttachedTo>,
            List<Map<String, dynamic>>
          >(
            attachedTos,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisForwardPathComponentAttachedTo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'components':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisForwardPathComponentComponent>,
            List<Map<String, dynamic>>
          >(
            components,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisForwardPathComponentComponent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinationVpcs':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisForwardPathComponentDestinationVpc>,
            List<Map<String, dynamic>>
          >(
            destinationVpcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisForwardPathComponentDestinationVpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inboundHeaders':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisForwardPathComponentInboundHeader>,
            List<Map<String, dynamic>>
          >(
            inboundHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisForwardPathComponentInboundHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outboundHeaders':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisForwardPathComponentOutboundHeader>,
            List<Map<String, dynamic>>
          >(
            outboundHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisForwardPathComponentOutboundHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routeTableRoutes':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisForwardPathComponentRouteTableRoute>,
            List<Map<String, dynamic>>
          >(
            routeTableRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisForwardPathComponentRouteTableRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securityGroupRules':
          pulumi.Input.mapInputValue<
            List<
              GetNetworkInsightsAnalysisForwardPathComponentSecurityGroupRule
            >,
            List<Map<String, dynamic>>
          >(
            securityGroupRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisForwardPathComponentSecurityGroupRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sequenceNumber': sequenceNumber,
      'sourceVpcs':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisForwardPathComponentSourceVpc>,
            List<Map<String, dynamic>>
          >(
            sourceVpcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisForwardPathComponentSourceVpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnets':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisForwardPathComponentSubnet>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisForwardPathComponentSubnet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transitGatewayRouteTableRoutes':
          pulumi.Input.mapInputValue<
            List<
              GetNetworkInsightsAnalysisForwardPathComponentTransitGatewayRouteTableRoute
            >,
            List<Map<String, dynamic>>
          >(
            transitGatewayRouteTableRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisForwardPathComponentTransitGatewayRouteTableRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transitGateways':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisForwardPathComponentTransitGateway>,
            List<Map<String, dynamic>>
          >(
            transitGateways,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisForwardPathComponentTransitGateway,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcs':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisForwardPathComponentVpc>,
            List<Map<String, dynamic>>
          >(
            vpcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisForwardPathComponentVpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aclRules: pulumi.decodeInput(
        map['aclRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisForwardPathComponentAclRule.fromMap,
        ),
      ),
      additionalDetails: pulumi.decodeInput(
        map['additionalDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisForwardPathComponentAdditionalDetail
              .fromMap,
        ),
      ),
      attachedTos: pulumi.decodeInput(
        map['attachedTos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisForwardPathComponentAttachedTo.fromMap,
        ),
      ),
      components: pulumi.decodeInput(
        map['components'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisForwardPathComponentComponent.fromMap,
        ),
      ),
      destinationVpcs: pulumi.decodeInput(
        map['destinationVpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisForwardPathComponentDestinationVpc.fromMap,
        ),
      ),
      inboundHeaders: pulumi.decodeInput(
        map['inboundHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisForwardPathComponentInboundHeader.fromMap,
        ),
      ),
      outboundHeaders: pulumi.decodeInput(
        map['outboundHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisForwardPathComponentOutboundHeader.fromMap,
        ),
      ),
      routeTableRoutes: pulumi.decodeInput(
        map['routeTableRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisForwardPathComponentRouteTableRoute.fromMap,
        ),
      ),
      securityGroupRules: pulumi.decodeInput(
        map['securityGroupRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisForwardPathComponentSecurityGroupRule
              .fromMap,
        ),
      ),
      sequenceNumber: pulumi.decodeInput(
        map['sequenceNumber'],
        pulumi.decodeInt,
      ),
      sourceVpcs: pulumi.decodeInput(
        map['sourceVpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisForwardPathComponentSourceVpc.fromMap,
        ),
      ),
      subnets: pulumi.decodeInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisForwardPathComponentSubnet.fromMap,
        ),
      ),
      transitGatewayRouteTableRoutes: pulumi.decodeInput(
        map['transitGatewayRouteTableRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisForwardPathComponentTransitGatewayRouteTableRoute
              .fromMap,
        ),
      ),
      transitGateways: pulumi.decodeInput(
        map['transitGateways'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisForwardPathComponentTransitGateway.fromMap,
        ),
      ),
      vpcs: pulumi.decodeInput(
        map['vpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisForwardPathComponentVpc.fromMap,
        ),
      ),
    );
  }
}
