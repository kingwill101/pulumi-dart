// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_insights_analysis_explanation_acl.dart';
import 'network_insights_analysis_explanation_acl_rule.dart';
import 'network_insights_analysis_explanation_attached_to.dart';
import 'network_insights_analysis_explanation_classic_load_balancer_listener.dart';
import 'network_insights_analysis_explanation_component.dart';
import 'network_insights_analysis_explanation_customer_gateway.dart';
import 'network_insights_analysis_explanation_destination.dart';
import 'network_insights_analysis_explanation_destination_vpc.dart';
import 'network_insights_analysis_explanation_elastic_load_balancer_listener.dart';
import 'network_insights_analysis_explanation_ingress_route_table.dart';
import 'network_insights_analysis_explanation_internet_gateway.dart';
import 'network_insights_analysis_explanation_load_balancer_target_group.dart';
import 'network_insights_analysis_explanation_nat_gateway.dart';
import 'network_insights_analysis_explanation_network_interface.dart';
import 'network_insights_analysis_explanation_port_range.dart';
import 'network_insights_analysis_explanation_prefix_list.dart';
import 'network_insights_analysis_explanation_route_table.dart';
import 'network_insights_analysis_explanation_route_table_route.dart';
import 'network_insights_analysis_explanation_security_group.dart';
import 'network_insights_analysis_explanation_security_group_rule.dart';
import 'network_insights_analysis_explanation_source_vpc.dart';
import 'network_insights_analysis_explanation_subnet.dart';
import 'network_insights_analysis_explanation_subnet_route_table.dart';
import 'network_insights_analysis_explanation_transit_gateway.dart';
import 'network_insights_analysis_explanation_transit_gateway_attachment.dart';
import 'network_insights_analysis_explanation_transit_gateway_route_table.dart';
import 'network_insights_analysis_explanation_transit_gateway_route_table_route.dart';
import 'network_insights_analysis_explanation_vpc.dart';
import 'network_insights_analysis_explanation_vpc_endpoint.dart';
import 'network_insights_analysis_explanation_vpc_peering_connection.dart';
import 'network_insights_analysis_explanation_vpn_connection.dart';
import 'network_insights_analysis_explanation_vpn_gateway.dart';

class const NetworkInsightsAnalysisExplanation({
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationAclRule>?>?
  aclRules,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationAcl>?>? acls,
  final pulumi.Input<String?>? address,
  final pulumi.Input<List<String>?>? addresses,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationAttachedTo>?>?
  attachedTos,
  final pulumi.Input<List<String>?>? availabilityZones,
  final pulumi.Input<List<String>?>? cidrs,
  final pulumi.Input<
    List<NetworkInsightsAnalysisExplanationClassicLoadBalancerListener>?
  >?
  classicLoadBalancerListeners,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationComponent>?>?
  components,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationCustomerGateway>?>?
  customerGateways,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationDestinationVpc>?>?
  destinationVpcs,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationDestination>?>?
  destinations,
  final pulumi.Input<String?>? direction,
  final pulumi.Input<
    List<NetworkInsightsAnalysisExplanationElasticLoadBalancerListener>?
  >?
  elasticLoadBalancerListeners,
  final pulumi.Input<String?>? explanationCode,
  final pulumi.Input<
    List<NetworkInsightsAnalysisExplanationIngressRouteTable>?
  >?
  ingressRouteTables,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationInternetGateway>?>?
  internetGateways,
  final pulumi.Input<String?>? loadBalancerArn,
  final pulumi.Input<int?>? loadBalancerListenerPort,
  final pulumi.Input<
    List<NetworkInsightsAnalysisExplanationLoadBalancerTargetGroup>?
  >?
  loadBalancerTargetGroup,
  final pulumi.Input<
    List<NetworkInsightsAnalysisExplanationLoadBalancerTargetGroup>?
  >?
  loadBalancerTargetGroups,
  final pulumi.Input<int?>? loadBalancerTargetPort,
  final pulumi.Input<String?>? missingComponent,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationNatGateway>?>?
  natGateways,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationNetworkInterface>?>?
  networkInterfaces,
  final pulumi.Input<String?>? packetField,
  final pulumi.Input<int?>? port,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationPortRange>?>?
  portRanges,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationPrefixList>?>?
  prefixLists,
  final pulumi.Input<List<String>?>? protocols,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationRouteTableRoute>?>?
  routeTableRoutes,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationRouteTable>?>?
  routeTables,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationSecurityGroup>?>?
  securityGroup,
  final pulumi.Input<
    List<NetworkInsightsAnalysisExplanationSecurityGroupRule>?
  >?
  securityGroupRules,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationSecurityGroup>?>?
  securityGroups,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationSourceVpc>?>?
  sourceVpcs,
  final pulumi.Input<String?>? state,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationSubnetRouteTable>?>?
  subnetRouteTables,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationSubnet>?>? subnets,
  final pulumi.Input<
    List<NetworkInsightsAnalysisExplanationTransitGatewayAttachment>?
  >?
  transitGatewayAttachments,
  final pulumi.Input<
    List<NetworkInsightsAnalysisExplanationTransitGatewayRouteTableRoute>?
  >?
  transitGatewayRouteTableRoutes,
  final pulumi.Input<
    List<NetworkInsightsAnalysisExplanationTransitGatewayRouteTable>?
  >?
  transitGatewayRouteTables,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationTransitGateway>?>?
  transitGateways,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationVpcEndpoint>?>?
  vpcEndpoints,
  final pulumi.Input<
    List<NetworkInsightsAnalysisExplanationVpcPeeringConnection>?
  >?
  vpcPeeringConnections,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationVpc>?>? vpcs,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationVpnConnection>?>?
  vpnConnections,
  final pulumi.Input<List<NetworkInsightsAnalysisExplanationVpnGateway>?>?
  vpnGateways,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aclRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationAclRule>,
            List<Map<String, dynamic>>
          >(
            aclRules,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationAclRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'acls':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationAcl>,
            List<Map<String, dynamic>>
          >(
            acls,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationAcl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'address': ?address,
      'addresses': ?addresses,
      'attachedTos':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationAttachedTo>,
            List<Map<String, dynamic>>
          >(
            attachedTos,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationAttachedTo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'availabilityZones': ?availabilityZones,
      'cidrs': ?cidrs,
      'classicLoadBalancerListeners':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationClassicLoadBalancerListener>,
            List<Map<String, dynamic>>
          >(
            classicLoadBalancerListeners,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationClassicLoadBalancerListener,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'components':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationComponent>,
            List<Map<String, dynamic>>
          >(
            components,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationComponent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customerGateways':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationCustomerGateway>,
            List<Map<String, dynamic>>
          >(
            customerGateways,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationCustomerGateway,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinationVpcs':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationDestinationVpc>,
            List<Map<String, dynamic>>
          >(
            destinationVpcs,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationDestinationVpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'direction': ?direction,
      'elasticLoadBalancerListeners':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationElasticLoadBalancerListener>,
            List<Map<String, dynamic>>
          >(
            elasticLoadBalancerListeners,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationElasticLoadBalancerListener,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'explanationCode': ?explanationCode,
      'ingressRouteTables':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationIngressRouteTable>,
            List<Map<String, dynamic>>
          >(
            ingressRouteTables,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationIngressRouteTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'internetGateways':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationInternetGateway>,
            List<Map<String, dynamic>>
          >(
            internetGateways,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationInternetGateway,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerArn': ?loadBalancerArn,
      'loadBalancerListenerPort': ?loadBalancerListenerPort,
      'loadBalancerTargetGroup':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationLoadBalancerTargetGroup>,
            List<Map<String, dynamic>>
          >(
            loadBalancerTargetGroup,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationLoadBalancerTargetGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerTargetGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationLoadBalancerTargetGroup>,
            List<Map<String, dynamic>>
          >(
            loadBalancerTargetGroups,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationLoadBalancerTargetGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerTargetPort': ?loadBalancerTargetPort,
      'missingComponent': ?missingComponent,
      'natGateways':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationNatGateway>,
            List<Map<String, dynamic>>
          >(
            natGateways,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationNatGateway,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'packetField': ?packetField,
      'port': ?port,
      'portRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationPortRange>,
            List<Map<String, dynamic>>
          >(
            portRanges,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationPortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'prefixLists':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationPrefixList>,
            List<Map<String, dynamic>>
          >(
            prefixLists,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationPrefixList,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protocols': ?protocols,
      'routeTableRoutes':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationRouteTableRoute>,
            List<Map<String, dynamic>>
          >(
            routeTableRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationRouteTableRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routeTables':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationRouteTable>,
            List<Map<String, dynamic>>
          >(
            routeTables,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationRouteTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securityGroup':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationSecurityGroup>,
            List<Map<String, dynamic>>
          >(
            securityGroup,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationSecurityGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securityGroupRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationSecurityGroupRule>,
            List<Map<String, dynamic>>
          >(
            securityGroupRules,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationSecurityGroupRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securityGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationSecurityGroup>,
            List<Map<String, dynamic>>
          >(
            securityGroups,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationSecurityGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceVpcs':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationSourceVpc>,
            List<Map<String, dynamic>>
          >(
            sourceVpcs,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationSourceVpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': ?state,
      'subnetRouteTables':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationSubnetRouteTable>,
            List<Map<String, dynamic>>
          >(
            subnetRouteTables,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationSubnetRouteTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationSubnet>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationSubnet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transitGatewayAttachments':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationTransitGatewayAttachment>,
            List<Map<String, dynamic>>
          >(
            transitGatewayAttachments,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationTransitGatewayAttachment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transitGatewayRouteTableRoutes':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              NetworkInsightsAnalysisExplanationTransitGatewayRouteTableRoute
            >,
            List<Map<String, dynamic>>
          >(
            transitGatewayRouteTableRoutes,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationTransitGatewayRouteTableRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transitGatewayRouteTables':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationTransitGatewayRouteTable>,
            List<Map<String, dynamic>>
          >(
            transitGatewayRouteTables,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationTransitGatewayRouteTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transitGateways':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationTransitGateway>,
            List<Map<String, dynamic>>
          >(
            transitGateways,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationTransitGateway,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationVpcEndpoint>,
            List<Map<String, dynamic>>
          >(
            vpcEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationVpcEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcPeeringConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationVpcPeeringConnection>,
            List<Map<String, dynamic>>
          >(
            vpcPeeringConnections,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationVpcPeeringConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcs':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationVpc>,
            List<Map<String, dynamic>>
          >(
            vpcs,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationVpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationVpnConnection>,
            List<Map<String, dynamic>>
          >(
            vpnConnections,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationVpnConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnGateways':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanationVpnGateway>,
            List<Map<String, dynamic>>
          >(
            vpnGateways,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanationVpnGateway,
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
          NetworkInsightsAnalysisExplanationAclRule.fromMap,
        ),
      ),
      acls: pulumi.decodeOptionalInput(
        map['acls'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationAcl.fromMap,
        ),
      ),
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      addresses: pulumi.decodeOptionalInput(
        map['addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      attachedTos: pulumi.decodeOptionalInput(
        map['attachedTos'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationAttachedTo.fromMap,
        ),
      ),
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cidrs: pulumi.decodeOptionalInput(
        map['cidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      classicLoadBalancerListeners: pulumi.decodeOptionalInput(
        map['classicLoadBalancerListeners'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationClassicLoadBalancerListener.fromMap,
        ),
      ),
      components: pulumi.decodeOptionalInput(
        map['components'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationComponent.fromMap,
        ),
      ),
      customerGateways: pulumi.decodeOptionalInput(
        map['customerGateways'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationCustomerGateway.fromMap,
        ),
      ),
      destinationVpcs: pulumi.decodeOptionalInput(
        map['destinationVpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationDestinationVpc.fromMap,
        ),
      ),
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationDestination.fromMap,
        ),
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      elasticLoadBalancerListeners: pulumi.decodeOptionalInput(
        map['elasticLoadBalancerListeners'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationElasticLoadBalancerListener.fromMap,
        ),
      ),
      explanationCode: pulumi.decodeOptionalInput(
        map['explanationCode'],
        pulumi.decodeString,
      ),
      ingressRouteTables: pulumi.decodeOptionalInput(
        map['ingressRouteTables'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationIngressRouteTable.fromMap,
        ),
      ),
      internetGateways: pulumi.decodeOptionalInput(
        map['internetGateways'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationInternetGateway.fromMap,
        ),
      ),
      loadBalancerArn: pulumi.decodeOptionalInput(
        map['loadBalancerArn'],
        pulumi.decodeString,
      ),
      loadBalancerListenerPort: pulumi.decodeOptionalInput(
        map['loadBalancerListenerPort'],
        pulumi.decodeInt,
      ),
      loadBalancerTargetGroup: pulumi.decodeOptionalInput(
        map['loadBalancerTargetGroup'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationLoadBalancerTargetGroup.fromMap,
        ),
      ),
      loadBalancerTargetGroups: pulumi.decodeOptionalInput(
        map['loadBalancerTargetGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationLoadBalancerTargetGroup.fromMap,
        ),
      ),
      loadBalancerTargetPort: pulumi.decodeOptionalInput(
        map['loadBalancerTargetPort'],
        pulumi.decodeInt,
      ),
      missingComponent: pulumi.decodeOptionalInput(
        map['missingComponent'],
        pulumi.decodeString,
      ),
      natGateways: pulumi.decodeOptionalInput(
        map['natGateways'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationNatGateway.fromMap,
        ),
      ),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationNetworkInterface.fromMap,
        ),
      ),
      packetField: pulumi.decodeOptionalInput(
        map['packetField'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      portRanges: pulumi.decodeOptionalInput(
        map['portRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationPortRange.fromMap,
        ),
      ),
      prefixLists: pulumi.decodeOptionalInput(
        map['prefixLists'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationPrefixList.fromMap,
        ),
      ),
      protocols: pulumi.decodeOptionalInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      routeTableRoutes: pulumi.decodeOptionalInput(
        map['routeTableRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationRouteTableRoute.fromMap,
        ),
      ),
      routeTables: pulumi.decodeOptionalInput(
        map['routeTables'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationRouteTable.fromMap,
        ),
      ),
      securityGroup: pulumi.decodeOptionalInput(
        map['securityGroup'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationSecurityGroup.fromMap,
        ),
      ),
      securityGroupRules: pulumi.decodeOptionalInput(
        map['securityGroupRules'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationSecurityGroupRule.fromMap,
        ),
      ),
      securityGroups: pulumi.decodeOptionalInput(
        map['securityGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationSecurityGroup.fromMap,
        ),
      ),
      sourceVpcs: pulumi.decodeOptionalInput(
        map['sourceVpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationSourceVpc.fromMap,
        ),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      subnetRouteTables: pulumi.decodeOptionalInput(
        map['subnetRouteTables'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationSubnetRouteTable.fromMap,
        ),
      ),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationSubnet.fromMap,
        ),
      ),
      transitGatewayAttachments: pulumi.decodeOptionalInput(
        map['transitGatewayAttachments'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationTransitGatewayAttachment.fromMap,
        ),
      ),
      transitGatewayRouteTableRoutes: pulumi.decodeOptionalInput(
        map['transitGatewayRouteTableRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationTransitGatewayRouteTableRoute
              .fromMap,
        ),
      ),
      transitGatewayRouteTables: pulumi.decodeOptionalInput(
        map['transitGatewayRouteTables'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationTransitGatewayRouteTable.fromMap,
        ),
      ),
      transitGateways: pulumi.decodeOptionalInput(
        map['transitGateways'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationTransitGateway.fromMap,
        ),
      ),
      vpcEndpoints: pulumi.decodeOptionalInput(
        map['vpcEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationVpcEndpoint.fromMap,
        ),
      ),
      vpcPeeringConnections: pulumi.decodeOptionalInput(
        map['vpcPeeringConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationVpcPeeringConnection.fromMap,
        ),
      ),
      vpcs: pulumi.decodeOptionalInput(
        map['vpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationVpc.fromMap,
        ),
      ),
      vpnConnections: pulumi.decodeOptionalInput(
        map['vpnConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationVpnConnection.fromMap,
        ),
      ),
      vpnGateways: pulumi.decodeOptionalInput(
        map['vpnGateways'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanationVpnGateway.fromMap,
        ),
      ),
    );
  }
}
