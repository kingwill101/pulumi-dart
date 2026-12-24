// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extension_chain.dart';
import 'lb_route_extension_load_balancing_scheme.dart';

/// {@template pulumi_networkservices_v1beta1_lb_route_extension_args_doc}
/// The set of arguments for LbRouteExtension.
/// {@endtemplate}
/// {@macro pulumi_networkservices_v1beta1_lb_route_extension_args_doc}
class const LbRouteExtensionArgs({
  /// Optional. A human-readable description of the resource.
  final pulumi.Input<String?>? description,

  /// A set of ordered extension chains that contain the match conditions and extensions to execute. Match conditions for each extension chain are evaluated in sequence for a given request. The first extension chain that has a condition that matches the request is executed. Any subsequent extension chains do not execute. Limited to 5 extension chains per resource.
  required final pulumi.Input<List<ExtensionChain>> extensionChains,

  /// A list of references to the forwarding rules to which this service extension is attached to. At least one forwarding rule is required. There can be only one `LbRouteExtension` resource per forwarding rule.
  required final pulumi.Input<List<String>> forwardingRules,

  /// Optional. Set of labels associated with the `LbRouteExtension` resource. The format must comply with [the following requirements](/compute/docs/labeling-resources#requirements).
  final pulumi.Input<Map<String, String>?>? labels,

  /// Required. User-provided ID of the `LbRouteExtension` resource to be created.
  required final pulumi.Input<String> lbRouteExtensionId,

  /// All backend services and forwarding rules referenced by this extension must share the same load balancing scheme. Supported values: `INTERNAL_MANAGED`, `EXTERNAL_MANAGED`. For more information, refer to [Choosing a load balancer](https://cloud.google.com/load-balancing/docs/backend-service).
  required final pulumi.Input<LbRouteExtensionLoadBalancingScheme>
  loadBalancingScheme,
  final pulumi.Input<String?>? location,

  /// Name of the `LbRouteExtension` resource in the following format: `projects/{project}/locations/{location}/lbRouteExtensions/{lb_route_extension}`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Optional. An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server can ignore the request if it has already been completed. The server guarantees that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, ignores the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'extensionChains':
          pulumi.Input.mapInputValue<
            List<ExtensionChain>,
            List<Map<String, dynamic>>
          >(
            extensionChains,
            (value) =>
                pulumi.Input.encodeList<ExtensionChain, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'forwardingRules': forwardingRules,
      'labels': ?labels,
      'lbRouteExtensionId': lbRouteExtensionId,
      'loadBalancingScheme':
          pulumi.Input.mapInputValue<
            LbRouteExtensionLoadBalancingScheme,
            String
          >(loadBalancingScheme, (value) => value.wireValue),
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'requestId': ?requestId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      extensionChains: pulumi.decodeInput(
        map['extensionChains'],
        (value) => pulumi.decodeObjectList(value, ExtensionChain.fromMap),
      ),
      forwardingRules: pulumi.decodeInput(
        map['forwardingRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lbRouteExtensionId: pulumi.decodeInput(
        map['lbRouteExtensionId'],
        pulumi.decodeString,
      ),
      loadBalancingScheme: pulumi.decodeEnumInput(
        map['loadBalancingScheme'],
        LbRouteExtensionLoadBalancingScheme.fromValue,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
    );
  }
}
