// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfigKubernetesGatewayServiceMeshRouteDestinations({
  /// Required. The clusters where the Gateway API HTTPRoute resource will be deployed to. Valid entries include the associated entities IDs configured in the Target resource and "@self" to include the Target cluster.
  required final pulumi.Input<List<String>> destinationIds,

  /// Optional. Whether to propagate the Kubernetes Service to the route destination clusters. The Service will always be deployed to the Target cluster even if the HTTPRoute is not. This option may be used to facilitiate successful DNS lookup in the route destination clusters. Can only be set to true if destinations are specified.
  final pulumi.Input<bool?>? propagateService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationIds': destinationIds,
      'propagateService': ?propagateService,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationIds: pulumi.decodeInput(
        map['destinationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      propagateService: pulumi.decodeOptionalInput(
        map['propagateService'],
        pulumi.decodeBool,
      ),
    );
  }
}
