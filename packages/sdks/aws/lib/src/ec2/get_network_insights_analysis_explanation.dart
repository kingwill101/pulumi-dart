// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_insights_analysis_explanation_acl.dart';
import 'get_network_insights_analysis_explanation_acl_rule.dart';
import 'get_network_insights_analysis_explanation_attached_to.dart';
import 'get_network_insights_analysis_explanation_classic_load_balancer_listener.dart';
import 'get_network_insights_analysis_explanation_component.dart';
import 'get_network_insights_analysis_explanation_customer_gateway.dart';
import 'get_network_insights_analysis_explanation_destination.dart';
import 'get_network_insights_analysis_explanation_destination_vpc.dart';
import 'get_network_insights_analysis_explanation_elastic_load_balancer_listener.dart';
import 'get_network_insights_analysis_explanation_ingress_route_table.dart';
import 'get_network_insights_analysis_explanation_internet_gateway.dart';
import 'get_network_insights_analysis_explanation_load_balancer_target_group.dart';
import 'get_network_insights_analysis_explanation_nat_gateway.dart';
import 'get_network_insights_analysis_explanation_network_interface.dart';
import 'get_network_insights_analysis_explanation_port_range.dart';
import 'get_network_insights_analysis_explanation_prefix_list.dart';
import 'get_network_insights_analysis_explanation_route_table.dart';
import 'get_network_insights_analysis_explanation_route_table_route.dart';
import 'get_network_insights_analysis_explanation_security_group.dart';
import 'get_network_insights_analysis_explanation_security_group_rule.dart';
import 'get_network_insights_analysis_explanation_source_vpc.dart';
import 'get_network_insights_analysis_explanation_subnet.dart';
import 'get_network_insights_analysis_explanation_subnet_route_table.dart';
import 'get_network_insights_analysis_explanation_transit_gateway.dart';
import 'get_network_insights_analysis_explanation_transit_gateway_attachment.dart';
import 'get_network_insights_analysis_explanation_transit_gateway_route_table.dart';
import 'get_network_insights_analysis_explanation_transit_gateway_route_table_route.dart';
import 'get_network_insights_analysis_explanation_vpc.dart';
import 'get_network_insights_analysis_explanation_vpc_endpoint.dart';
import 'get_network_insights_analysis_explanation_vpc_peering_connection.dart';
import 'get_network_insights_analysis_explanation_vpn_connection.dart';
import 'get_network_insights_analysis_explanation_vpn_gateway.dart';

class const GetNetworkInsightsAnalysisExplanation({
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationAclRule>
  >
  aclRules,
  required final pulumi.Input<List<GetNetworkInsightsAnalysisExplanationAcl>>
  acls,
  required final pulumi.Input<String> address,
  required final pulumi.Input<List<String>> addresses,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationAttachedTo>
  >
  attachedTos,
  required final pulumi.Input<List<String>> availabilityZones,
  required final pulumi.Input<List<String>> cidrs,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationClassicLoadBalancerListener>
  >
  classicLoadBalancerListeners,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationComponent>
  >
  components,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationCustomerGateway>
  >
  customerGateways,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationDestinationVpc>
  >
  destinationVpcs,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationDestination>
  >
  destinations,
  required final pulumi.Input<String> direction,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationElasticLoadBalancerListener>
  >
  elasticLoadBalancerListeners,
  required final pulumi.Input<String> explanationCode,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationIngressRouteTable>
  >
  ingressRouteTables,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationInternetGateway>
  >
  internetGateways,
  required final pulumi.Input<String> loadBalancerArn,
  required final pulumi.Input<int> loadBalancerListenerPort,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationLoadBalancerTargetGroup>
  >
  loadBalancerTargetGroup,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationLoadBalancerTargetGroup>
  >
  loadBalancerTargetGroups,
  required final pulumi.Input<int> loadBalancerTargetPort,
  required final pulumi.Input<String> missingComponent,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationNatGateway>
  >
  natGateways,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationNetworkInterface>
  >
  networkInterfaces,
  required final pulumi.Input<String> packetField,
  required final pulumi.Input<int> port,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationPortRange>
  >
  portRanges,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationPrefixList>
  >
  prefixLists,
  required final pulumi.Input<List<String>> protocols,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationRouteTableRoute>
  >
  routeTableRoutes,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationRouteTable>
  >
  routeTables,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationSecurityGroup>
  >
  securityGroup,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationSecurityGroupRule>
  >
  securityGroupRules,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationSecurityGroup>
  >
  securityGroups,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationSourceVpc>
  >
  sourceVpcs,
  required final pulumi.Input<String> state,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationSubnetRouteTable>
  >
  subnetRouteTables,
  required final pulumi.Input<List<GetNetworkInsightsAnalysisExplanationSubnet>>
  subnets,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationTransitGatewayAttachment>
  >
  transitGatewayAttachments,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationTransitGatewayRouteTableRoute>
  >
  transitGatewayRouteTableRoutes,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationTransitGatewayRouteTable>
  >
  transitGatewayRouteTables,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationTransitGateway>
  >
  transitGateways,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationVpcEndpoint>
  >
  vpcEndpoints,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationVpcPeeringConnection>
  >
  vpcPeeringConnections,
  required final pulumi.Input<List<GetNetworkInsightsAnalysisExplanationVpc>>
  vpcs,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationVpnConnection>
  >
  vpnConnections,
  required final pulumi.Input<
    List<GetNetworkInsightsAnalysisExplanationVpnGateway>
  >
  vpnGateways,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aclRules':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationAclRule>,
            List<Map<String, dynamic>>
          >(
            aclRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationAclRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'acls':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationAcl>,
            List<Map<String, dynamic>>
          >(
            acls,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationAcl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'address': address,
      'addresses': addresses,
      'attachedTos':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationAttachedTo>,
            List<Map<String, dynamic>>
          >(
            attachedTos,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationAttachedTo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'availabilityZones': availabilityZones,
      'cidrs': cidrs,
      'classicLoadBalancerListeners':
          pulumi.Input.mapInputValue<
            List<
              GetNetworkInsightsAnalysisExplanationClassicLoadBalancerListener
            >,
            List<Map<String, dynamic>>
          >(
            classicLoadBalancerListeners,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationClassicLoadBalancerListener,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'components':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationComponent>,
            List<Map<String, dynamic>>
          >(
            components,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationComponent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customerGateways':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationCustomerGateway>,
            List<Map<String, dynamic>>
          >(
            customerGateways,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationCustomerGateway,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinationVpcs':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationDestinationVpc>,
            List<Map<String, dynamic>>
          >(
            destinationVpcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationDestinationVpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinations':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'direction': direction,
      'elasticLoadBalancerListeners':
          pulumi.Input.mapInputValue<
            List<
              GetNetworkInsightsAnalysisExplanationElasticLoadBalancerListener
            >,
            List<Map<String, dynamic>>
          >(
            elasticLoadBalancerListeners,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationElasticLoadBalancerListener,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'explanationCode': explanationCode,
      'ingressRouteTables':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationIngressRouteTable>,
            List<Map<String, dynamic>>
          >(
            ingressRouteTables,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationIngressRouteTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'internetGateways':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationInternetGateway>,
            List<Map<String, dynamic>>
          >(
            internetGateways,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationInternetGateway,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerArn': loadBalancerArn,
      'loadBalancerListenerPort': loadBalancerListenerPort,
      'loadBalancerTargetGroup':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationLoadBalancerTargetGroup>,
            List<Map<String, dynamic>>
          >(
            loadBalancerTargetGroup,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationLoadBalancerTargetGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerTargetGroups':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationLoadBalancerTargetGroup>,
            List<Map<String, dynamic>>
          >(
            loadBalancerTargetGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationLoadBalancerTargetGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerTargetPort': loadBalancerTargetPort,
      'missingComponent': missingComponent,
      'natGateways':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationNatGateway>,
            List<Map<String, dynamic>>
          >(
            natGateways,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationNatGateway,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkInterfaces':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'packetField': packetField,
      'port': port,
      'portRanges':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationPortRange>,
            List<Map<String, dynamic>>
          >(
            portRanges,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationPortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prefixLists':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationPrefixList>,
            List<Map<String, dynamic>>
          >(
            prefixLists,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationPrefixList,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protocols': protocols,
      'routeTableRoutes':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationRouteTableRoute>,
            List<Map<String, dynamic>>
          >(
            routeTableRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationRouteTableRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routeTables':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationRouteTable>,
            List<Map<String, dynamic>>
          >(
            routeTables,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationRouteTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securityGroup':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationSecurityGroup>,
            List<Map<String, dynamic>>
          >(
            securityGroup,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationSecurityGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securityGroupRules':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationSecurityGroupRule>,
            List<Map<String, dynamic>>
          >(
            securityGroupRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationSecurityGroupRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securityGroups':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationSecurityGroup>,
            List<Map<String, dynamic>>
          >(
            securityGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationSecurityGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceVpcs':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationSourceVpc>,
            List<Map<String, dynamic>>
          >(
            sourceVpcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationSourceVpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': state,
      'subnetRouteTables':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationSubnetRouteTable>,
            List<Map<String, dynamic>>
          >(
            subnetRouteTables,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationSubnetRouteTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnets':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationSubnet>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationSubnet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transitGatewayAttachments':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationTransitGatewayAttachment>,
            List<Map<String, dynamic>>
          >(
            transitGatewayAttachments,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationTransitGatewayAttachment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transitGatewayRouteTableRoutes':
          pulumi.Input.mapInputValue<
            List<
              GetNetworkInsightsAnalysisExplanationTransitGatewayRouteTableRoute
            >,
            List<Map<String, dynamic>>
          >(
            transitGatewayRouteTableRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationTransitGatewayRouteTableRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transitGatewayRouteTables':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationTransitGatewayRouteTable>,
            List<Map<String, dynamic>>
          >(
            transitGatewayRouteTables,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationTransitGatewayRouteTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transitGateways':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationTransitGateway>,
            List<Map<String, dynamic>>
          >(
            transitGateways,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationTransitGateway,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcEndpoints':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationVpcEndpoint>,
            List<Map<String, dynamic>>
          >(
            vpcEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationVpcEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcPeeringConnections':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationVpcPeeringConnection>,
            List<Map<String, dynamic>>
          >(
            vpcPeeringConnections,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationVpcPeeringConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcs':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationVpc>,
            List<Map<String, dynamic>>
          >(
            vpcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationVpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnConnections':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationVpnConnection>,
            List<Map<String, dynamic>>
          >(
            vpnConnections,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationVpnConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnGateways':
          pulumi.Input.mapInputValue<
            List<GetNetworkInsightsAnalysisExplanationVpnGateway>,
            List<Map<String, dynamic>>
          >(
            vpnGateways,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsAnalysisExplanationVpnGateway,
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
          GetNetworkInsightsAnalysisExplanationAclRule.fromMap,
        ),
      ),
      acls: pulumi.decodeInput(
        map['acls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationAcl.fromMap,
        ),
      ),
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      addresses: pulumi.decodeInput(
        map['addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      attachedTos: pulumi.decodeInput(
        map['attachedTos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationAttachedTo.fromMap,
        ),
      ),
      availabilityZones: pulumi.decodeInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cidrs: pulumi.decodeInput(
        map['cidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      classicLoadBalancerListeners: pulumi.decodeInput(
        map['classicLoadBalancerListeners'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationClassicLoadBalancerListener
              .fromMap,
        ),
      ),
      components: pulumi.decodeInput(
        map['components'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationComponent.fromMap,
        ),
      ),
      customerGateways: pulumi.decodeInput(
        map['customerGateways'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationCustomerGateway.fromMap,
        ),
      ),
      destinationVpcs: pulumi.decodeInput(
        map['destinationVpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationDestinationVpc.fromMap,
        ),
      ),
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationDestination.fromMap,
        ),
      ),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      elasticLoadBalancerListeners: pulumi.decodeInput(
        map['elasticLoadBalancerListeners'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationElasticLoadBalancerListener
              .fromMap,
        ),
      ),
      explanationCode: pulumi.decodeInput(
        map['explanationCode'],
        pulumi.decodeString,
      ),
      ingressRouteTables: pulumi.decodeInput(
        map['ingressRouteTables'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationIngressRouteTable.fromMap,
        ),
      ),
      internetGateways: pulumi.decodeInput(
        map['internetGateways'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationInternetGateway.fromMap,
        ),
      ),
      loadBalancerArn: pulumi.decodeInput(
        map['loadBalancerArn'],
        pulumi.decodeString,
      ),
      loadBalancerListenerPort: pulumi.decodeInput(
        map['loadBalancerListenerPort'],
        pulumi.decodeInt,
      ),
      loadBalancerTargetGroup: pulumi.decodeInput(
        map['loadBalancerTargetGroup'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationLoadBalancerTargetGroup.fromMap,
        ),
      ),
      loadBalancerTargetGroups: pulumi.decodeInput(
        map['loadBalancerTargetGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationLoadBalancerTargetGroup.fromMap,
        ),
      ),
      loadBalancerTargetPort: pulumi.decodeInput(
        map['loadBalancerTargetPort'],
        pulumi.decodeInt,
      ),
      missingComponent: pulumi.decodeInput(
        map['missingComponent'],
        pulumi.decodeString,
      ),
      natGateways: pulumi.decodeInput(
        map['natGateways'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationNatGateway.fromMap,
        ),
      ),
      networkInterfaces: pulumi.decodeInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationNetworkInterface.fromMap,
        ),
      ),
      packetField: pulumi.decodeInput(map['packetField'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      portRanges: pulumi.decodeInput(
        map['portRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationPortRange.fromMap,
        ),
      ),
      prefixLists: pulumi.decodeInput(
        map['prefixLists'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationPrefixList.fromMap,
        ),
      ),
      protocols: pulumi.decodeInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      routeTableRoutes: pulumi.decodeInput(
        map['routeTableRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationRouteTableRoute.fromMap,
        ),
      ),
      routeTables: pulumi.decodeInput(
        map['routeTables'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationRouteTable.fromMap,
        ),
      ),
      securityGroup: pulumi.decodeInput(
        map['securityGroup'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationSecurityGroup.fromMap,
        ),
      ),
      securityGroupRules: pulumi.decodeInput(
        map['securityGroupRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationSecurityGroupRule.fromMap,
        ),
      ),
      securityGroups: pulumi.decodeInput(
        map['securityGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationSecurityGroup.fromMap,
        ),
      ),
      sourceVpcs: pulumi.decodeInput(
        map['sourceVpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationSourceVpc.fromMap,
        ),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      subnetRouteTables: pulumi.decodeInput(
        map['subnetRouteTables'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationSubnetRouteTable.fromMap,
        ),
      ),
      subnets: pulumi.decodeInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationSubnet.fromMap,
        ),
      ),
      transitGatewayAttachments: pulumi.decodeInput(
        map['transitGatewayAttachments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationTransitGatewayAttachment.fromMap,
        ),
      ),
      transitGatewayRouteTableRoutes: pulumi.decodeInput(
        map['transitGatewayRouteTableRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationTransitGatewayRouteTableRoute
              .fromMap,
        ),
      ),
      transitGatewayRouteTables: pulumi.decodeInput(
        map['transitGatewayRouteTables'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationTransitGatewayRouteTable.fromMap,
        ),
      ),
      transitGateways: pulumi.decodeInput(
        map['transitGateways'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationTransitGateway.fromMap,
        ),
      ),
      vpcEndpoints: pulumi.decodeInput(
        map['vpcEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationVpcEndpoint.fromMap,
        ),
      ),
      vpcPeeringConnections: pulumi.decodeInput(
        map['vpcPeeringConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationVpcPeeringConnection.fromMap,
        ),
      ),
      vpcs: pulumi.decodeInput(
        map['vpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationVpc.fromMap,
        ),
      ),
      vpnConnections: pulumi.decodeInput(
        map['vpnConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationVpnConnection.fromMap,
        ),
      ),
      vpnGateways: pulumi.decodeInput(
        map['vpnGateways'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanationVpnGateway.fromMap,
        ),
      ),
    );
  }
}
