// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_engine_version_endpoint_response_networkmanagement_v1beta1.dart';
import 'cloud_function_endpoint_response_networkmanagement_v1beta1.dart';
import 'cloud_run_revision_endpoint_response_networkmanagement_v1beta1.dart';

/// Source or destination of the Connectivity Test.
class const EndpointResponseNetworkmanagementV1beta1({
  /// An [App Engine](https://cloud.google.com/appengine) [service version](https://cloud.google.com/appengine/docs/admin-api/reference/rest/v1/apps.services.versions).
  required final pulumi.Input<
    AppEngineVersionEndpointResponseNetworkmanagementV1beta1
  >
  appEngineVersion,

  /// A [Cloud Function](https://cloud.google.com/functions).
  required final pulumi.Input<
    CloudFunctionEndpointResponseNetworkmanagementV1beta1
  >
  cloudFunction,

  /// A [Cloud Run](https://cloud.google.com/run) [revision](https://cloud.google.com/run/docs/reference/rest/v1/namespaces.revisions/get)
  required final pulumi.Input<
    CloudRunRevisionEndpointResponseNetworkmanagementV1beta1
  >
  cloudRunRevision,

  /// A [Cloud SQL](https://cloud.google.com/sql) instance URI.
  required final pulumi.Input<String> cloudSqlInstance,

  /// A forwarding rule and its corresponding IP address represent the frontend configuration of a Google Cloud load balancer. Forwarding rules are also used for protocol forwarding, Private Service Connect and other network services to provide forwarding information in the control plane. Format: projects/{project}/global/forwardingRules/{id} or projects/{project}/regions/{region}/forwardingRules/{id}
  required final pulumi.Input<String> forwardingRule,

  /// Specifies the type of the target of the forwarding rule.
  required final pulumi.Input<String> forwardingRuleTarget,

  /// A cluster URI for [Google Kubernetes Engine master](https://cloud.google.com/kubernetes-engine/docs/concepts/cluster-architecture).
  required final pulumi.Input<String> gkeMasterCluster,

  /// A Compute Engine instance URI.
  required final pulumi.Input<String> instance,

  /// The IP address of the endpoint, which can be an external or internal IP. An IPv6 address is only allowed when the test's destination is a [global load balancer VIP](https://cloud.google.com/load-balancing/docs/load-balancing-overview).
  required final pulumi.Input<String> ipAddress,

  /// ID of the load balancer the forwarding rule points to. Empty for forwarding rules not related to load balancers.
  required final pulumi.Input<String> loadBalancerId,

  /// Type of the load balancer the forwarding rule points to.
  required final pulumi.Input<String> loadBalancerType,

  /// A Compute Engine network URI.
  required final pulumi.Input<String> network,

  /// Type of the network where the endpoint is located. Applicable only to source endpoint, as destination network type can be inferred from the source.
  required final pulumi.Input<String> networkType,

  /// The IP protocol port of the endpoint. Only applicable when protocol is TCP or UDP.
  required final pulumi.Input<int> port,

  /// Project ID where the endpoint is located. The Project ID can be derived from the URI if you provide a VM instance or network URI. The following are two cases where you must provide the project ID: 1. Only the IP address is specified, and the IP address is within a Google Cloud project. 2. When you are using Shared VPC and the IP address that you provide is from the service project. In this case, the network that the IP address resides in is defined in the host project.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appEngineVersion':
          pulumi.Input.mapInputValue<
            AppEngineVersionEndpointResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(appEngineVersion, (value) => value.toMap()),
      'cloudFunction':
          pulumi.Input.mapInputValue<
            CloudFunctionEndpointResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(cloudFunction, (value) => value.toMap()),
      'cloudRunRevision':
          pulumi.Input.mapInputValue<
            CloudRunRevisionEndpointResponseNetworkmanagementV1beta1,
            Map<String, dynamic>
          >(cloudRunRevision, (value) => value.toMap()),
      'cloudSqlInstance': cloudSqlInstance,
      'forwardingRule': forwardingRule,
      'forwardingRuleTarget': forwardingRuleTarget,
      'gkeMasterCluster': gkeMasterCluster,
      'instance': instance,
      'ipAddress': ipAddress,
      'loadBalancerId': loadBalancerId,
      'loadBalancerType': loadBalancerType,
      'network': network,
      'networkType': networkType,
      'port': port,
      'project': project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appEngineVersion: pulumi.decodeObjectInput(
        map['appEngineVersion'],
        AppEngineVersionEndpointResponseNetworkmanagementV1beta1.fromMap,
      ),
      cloudFunction: pulumi.decodeObjectInput(
        map['cloudFunction'],
        CloudFunctionEndpointResponseNetworkmanagementV1beta1.fromMap,
      ),
      cloudRunRevision: pulumi.decodeObjectInput(
        map['cloudRunRevision'],
        CloudRunRevisionEndpointResponseNetworkmanagementV1beta1.fromMap,
      ),
      cloudSqlInstance: pulumi.decodeInput(
        map['cloudSqlInstance'],
        pulumi.decodeString,
      ),
      forwardingRule: pulumi.decodeInput(
        map['forwardingRule'],
        pulumi.decodeString,
      ),
      forwardingRuleTarget: pulumi.decodeInput(
        map['forwardingRuleTarget'],
        pulumi.decodeString,
      ),
      gkeMasterCluster: pulumi.decodeInput(
        map['gkeMasterCluster'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      loadBalancerId: pulumi.decodeInput(
        map['loadBalancerId'],
        pulumi.decodeString,
      ),
      loadBalancerType: pulumi.decodeInput(
        map['loadBalancerType'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      networkType: pulumi.decodeInput(map['networkType'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
