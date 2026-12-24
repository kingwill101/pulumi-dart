// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_load_distribution_target_response.dart';

/// Load Distribution Policy of an application gateway.
class const ApplicationGatewayLoadDistributionPolicyResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Load Distribution Targets resource of an application gateway.
  final pulumi.Input<String?>? loadDistributionAlgorithm,

  /// Load Distribution Targets resource of an application gateway.
  final pulumi.Input<List<ApplicationGatewayLoadDistributionTargetResponse>?>?
  loadDistributionTargets,

  /// Name of the load distribution policy that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the Load Distribution Policy resource.
  required final pulumi.Input<String> provisioningState,

  /// Type of the resource.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'id': ?id,
      'loadDistributionAlgorithm': ?loadDistributionAlgorithm,
      'loadDistributionTargets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayLoadDistributionTargetResponse>,
            List<Map<String, dynamic>>
          >(
            loadDistributionTargets,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayLoadDistributionTargetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'provisioningState': provisioningState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      loadDistributionAlgorithm: pulumi.decodeOptionalInput(
        map['loadDistributionAlgorithm'],
        pulumi.decodeString,
      ),
      loadDistributionTargets: pulumi.decodeOptionalInput(
        map['loadDistributionTargets'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayLoadDistributionTargetResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
