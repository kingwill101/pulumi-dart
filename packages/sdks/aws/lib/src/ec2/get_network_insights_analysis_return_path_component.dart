// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_insights_analysis_return_path_component_acl_rule.dart';
import 'get_network_insights_analysis_return_path_component_additional_detail.dart';
import 'get_network_insights_analysis_return_path_component_attached_to.dart';
import 'get_network_insights_analysis_return_path_component_component.dart';
import 'get_network_insights_analysis_return_path_component_destination_vpc.dart';
import 'get_network_insights_analysis_return_path_component_inbound_header.dart';
import 'get_network_insights_analysis_return_path_component_outbound_header.dart';
import 'get_network_insights_analysis_return_path_component_route_table_route.dart';
import 'get_network_insights_analysis_return_path_component_security_group_rule.dart';
import 'get_network_insights_analysis_return_path_component_source_vpc.dart';
import 'get_network_insights_analysis_return_path_component_subnet.dart';
import 'get_network_insights_analysis_return_path_component_transit_gateway.dart';
import 'get_network_insights_analysis_return_path_component_transit_gateway_route_table_route.dart';
import 'get_network_insights_analysis_return_path_component_vpc.dart';

class const GetNetworkInsightsAnalysisReturnPathComponent({
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisReturnPathComponentAclRule>
  >
  aclRules,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisReturnPathComponentAdditionalDetail>
  >
  additionalDetails,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisReturnPathComponentAttachedTo>
  >
  attachedTos,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisReturnPathComponentComponent>
  >
  components,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisReturnPathComponentDestinationVpc>
  >
  destinationVpcs,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisReturnPathComponentInboundHeader>
  >
  inboundHeaders,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisReturnPathComponentOutboundHeader>
  >
  outboundHeaders,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisReturnPathComponentRouteTableRoute>
  >
  routeTableRoutes,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisReturnPathComponentSecurityGroupRule>
  >
  securityGroupRules,
  required final pulumi.Input<int> sequenceNumber,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisReturnPathComponentSourceVpc>
  >
  sourceVpcs,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisReturnPathComponentSubnet>
  >
  subnets,
  required final pulumi.Input<
    List<
      GetNetworkInsightsAnalysisReturnPathComponentTransitGatewayRouteTableRoute
    >
  >
  transitGatewayRouteTableRoutes,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisReturnPathComponentTransitGateway>
  >
  transitGateways,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisReturnPathComponentVpc>
  >
  vpcs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aclRules':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisReturnPathComponentAclRule>,
            List<Map<String, dynamic>>
          >(
            aclRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisReturnPathComponentAclRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'additionalDetails':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisReturnPathComponentAdditionalDetail>,
            List<Map<String, dynamic>>
          >(
            additionalDetails,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisReturnPathComponentAdditionalDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'attachedTos':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisReturnPathComponentAttachedTo>,
            List<Map<String, dynamic>>
          >(
            attachedTos,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisReturnPathComponentAttachedTo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'components':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisReturnPathComponentComponent>,
            List<Map<String, dynamic>>
          >(
            components,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisReturnPathComponentComponent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinationVpcs':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisReturnPathComponentDestinationVpc>,
            List<Map<String, dynamic>>
          >(
            destinationVpcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisReturnPathComponentDestinationVpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inboundHeaders':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisReturnPathComponentInboundHeader>,
            List<Map<String, dynamic>>
          >(
            inboundHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisReturnPathComponentInboundHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outboundHeaders':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisReturnPathComponentOutboundHeader>,
            List<Map<String, dynamic>>
          >(
            outboundHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisReturnPathComponentOutboundHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routeTableRoutes':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisReturnPathComponentRouteTableRoute>,
            List<Map<String, dynamic>>
          >(
            routeTableRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisReturnPathComponentRouteTableRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securityGroupRules':
          pulumi.Input.mapInputValue<
            List<
              GetNetworkInsightsAnalysisReturnPathComponentSecurityGroupRule
            >,
            List<Map<String, dynamic>>
          >(
            securityGroupRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisReturnPathComponentSecurityGroupRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sequenceNumber': sequenceNumber,
      'sourceVpcs':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisReturnPathComponentSourceVpc>,
            List<Map<String, dynamic>>
          >(
            sourceVpcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisReturnPathComponentSourceVpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnets':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisReturnPathComponentSubnet>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisReturnPathComponentSubnet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transitGatewayRouteTableRoutes':
          pulumi.Input.mapInputValue<
            List<
              GetNetworkInsightsAnalysisReturnPathComponentTransitGatewayRouteTableRoute
            >,
            List<Map<String, dynamic>>
          >(
            transitGatewayRouteTableRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisReturnPathComponentTransitGatewayRouteTableRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transitGateways':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisReturnPathComponentTransitGateway>,
            List<Map<String, dynamic>>
          >(
            transitGateways,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisReturnPathComponentTransitGateway,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcs':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisReturnPathComponentVpc>,
            List<Map<String, dynamic>>
          >(
            vpcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisReturnPathComponentVpc,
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
          GetNetworkInsightsAnalysisReturnPathComponentAclRule.fromMap,
        ),
      ),
      additionalDetails: pulumi.decodeInput(
        map['additionalDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisReturnPathComponentAdditionalDetail.fromMap,
        ),
      ),
      attachedTos: pulumi.decodeInput(
        map['attachedTos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisReturnPathComponentAttachedTo.fromMap,
        ),
      ),
      components: pulumi.decodeInput(
        map['components'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisReturnPathComponentComponent.fromMap,
        ),
      ),
      destinationVpcs: pulumi.decodeInput(
        map['destinationVpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisReturnPathComponentDestinationVpc.fromMap,
        ),
      ),
      inboundHeaders: pulumi.decodeInput(
        map['inboundHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisReturnPathComponentInboundHeader.fromMap,
        ),
      ),
      outboundHeaders: pulumi.decodeInput(
        map['outboundHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisReturnPathComponentOutboundHeader.fromMap,
        ),
      ),
      routeTableRoutes: pulumi.decodeInput(
        map['routeTableRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisReturnPathComponentRouteTableRoute.fromMap,
        ),
      ),
      securityGroupRules: pulumi.decodeInput(
        map['securityGroupRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisReturnPathComponentSecurityGroupRule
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
          GetNetworkInsightsAnalysisReturnPathComponentSourceVpc.fromMap,
        ),
      ),
      subnets: pulumi.decodeInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisReturnPathComponentSubnet.fromMap,
        ),
      ),
      transitGatewayRouteTableRoutes: pulumi.decodeInput(
        map['transitGatewayRouteTableRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisReturnPathComponentTransitGatewayRouteTableRoute
              .fromMap,
        ),
      ),
      transitGateways: pulumi.decodeInput(
        map['transitGateways'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisReturnPathComponentTransitGateway.fromMap,
        ),
      ),
      vpcs: pulumi.decodeInput(
        map['vpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisReturnPathComponentVpc.fromMap,
        ),
      ),
    );
  }
}
