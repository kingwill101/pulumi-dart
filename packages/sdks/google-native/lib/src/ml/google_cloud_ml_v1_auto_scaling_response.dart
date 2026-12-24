// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_metric_spec_response.dart';

/// Options for automatically scaling a model.
class const GoogleCloudMlV1AutoScalingResponse({
  /// The maximum number of nodes to scale this model under load. The actual value will depend on resource quota and availability.
  required final pulumi.Input<int> maxNodes,

  /// MetricSpec contains the specifications to use to calculate the desired nodes count.
  required final pulumi.Input<List<GoogleCloudMlV1MetricSpecResponse>> metrics,

  /// Optional. The minimum number of nodes to allocate for this model. These nodes are always up, starting from the time the model is deployed. Therefore, the cost of operating this model will be at least `rate` * `min_nodes` * number of hours since last billing cycle, where `rate` is the cost per node-hour as documented in the [pricing guide](/ml-engine/docs/pricing), even if no predictions are performed. There is additional cost for each prediction performed. Unlike manual scaling, if the load gets too heavy for the nodes that are up, the service will automatically add nodes to handle the increased load as well as scale back as traffic drops, always maintaining at least `min_nodes`. You will be charged for the time in which additional nodes are used. If `min_nodes` is not specified and AutoScaling is used with a [legacy (MLS1) machine type](/ml-engine/docs/machine-types-online-prediction), `min_nodes` defaults to 0, in which case, when traffic to a model stops (and after a cool-down period), nodes will be shut down and no charges will be incurred until traffic to the model resumes. If `min_nodes` is not specified and AutoScaling is used with a [Compute Engine (N1) machine type](/ml-engine/docs/machine-types-online-prediction), `min_nodes` defaults to 1. `min_nodes` must be at least 1 for use with a Compute Engine machine type. You can set `min_nodes` when creating the model version, and you can also update `min_nodes` for an existing version: update_body.json: { 'autoScaling': { 'minNodes': 5 } } HTTP request: PATCH https://ml.googleapis.com/v1/{name=projects/*/models/*/versions/*}?update_mask=autoScaling.minNodes -d @./update_body.json
  required final pulumi.Input<int> minNodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxNodes': maxNodes,
      'metrics':
          pulumi.Input.mapInputValue<
            List<GoogleCloudMlV1MetricSpecResponse>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudMlV1MetricSpecResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'minNodes': minNodes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxNodes: pulumi.decodeInput(map['maxNodes'], pulumi.decodeInt),
      metrics: pulumi.decodeInput(
        map['metrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudMlV1MetricSpecResponse.fromMap,
        ),
      ),
      minNodes: pulumi.decodeInput(map['minNodes'], pulumi.decodeInt),
    );
  }
}
