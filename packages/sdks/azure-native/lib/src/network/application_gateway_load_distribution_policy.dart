// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_load_distribution_target.dart';

/// Load Distribution Policy of an application gateway.
class const ApplicationGatewayLoadDistributionPolicy({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Load Distribution Targets resource of an application gateway.
  final pulumi.Input<dynamic>? loadDistributionAlgorithm,

  /// Load Distribution Targets resource of an application gateway.
  final pulumi.Input<List<ApplicationGatewayLoadDistributionTarget>?>?
  loadDistributionTargets,

  /// Name of the load distribution policy that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'loadDistributionAlgorithm': ?loadDistributionAlgorithm,
      'loadDistributionTargets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayLoadDistributionTarget>,
            List<Map<String, dynamic>>
          >(
            loadDistributionTargets,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayLoadDistributionTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      loadDistributionAlgorithm: pulumi.decodeOptionalInput(
        map['loadDistributionAlgorithm'],
        (value) => value,
      ),
      loadDistributionTargets: pulumi.decodeOptionalInput(
        map['loadDistributionTargets'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayLoadDistributionTarget.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
