// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'index_dedicated_infrastructure.dart';
import 'index_dense_scann.dart';

/// Input properties used for looking up and filtering Index resources.
class const IndexState({
  /// The ID of the parent Collection.
  final pulumi.Input<String?>? collectionId,

  /// [Output only] Create time stamp
  final pulumi.Input<String?>? createTime,

  /// Dedicated infrastructure for the index. This field belongs to the
  /// `infraType` oneof; if omitted, the server populates it with the
  /// default `PERFORMANCE_OPTIMIZED` mode and an autoscaling spec of
  /// `min_replica_count=2`, `max_replica_count=2`.
  /// Structure is documented below.
  final pulumi.Input<IndexDedicatedInfrastructure?>? dedicatedInfrastructure,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Dense ScaNN index configuration. This field belongs to the
  /// `indexType` oneof; if omitted, the server populates it with default
  /// ScaNN settings.
  /// Structure is documented below.
  final pulumi.Input<IndexDenseScann?>? denseScann,

  /// User-specified description of the index
  final pulumi.Input<String?>? description,

  /// User-specified display name of the index
  final pulumi.Input<String?>? displayName,

  /// Distance metric used for indexing. If not specified, will default to
  /// `DOT_PRODUCT`.
  /// Possible values are: `DOT_PRODUCT`, `COSINE_DISTANCE`.
  final pulumi.Input<String?>? distanceMetric,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// The fields to push into the index to enable fast ANN inline filtering.
  final pulumi.Input<List<String>?>? filterFields,

  /// The collection schema field to index.
  final pulumi.Input<String?>? indexField,

  /// ID of the Index to create.
  /// The id must be 1-63 characters long, and comply with
  /// [RFC1035](https://www.ietf.org/rfc/rfc1035.txt).
  /// Specifically, it must be 1-63 characters long and match the regular
  /// expression `a-z?`.
  final pulumi.Input<String?>? indexId,

  /// Labels as key value pairs.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// Identifier. name of resource
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Whether to skip waiting for the index to be created. Building an ANN
  /// index over a large collection can take several hours; setting `skipWait`
  /// to `true` causes Terraform to return as soon as the creation request is
  /// accepted rather than blocking until the long-running build completes
  /// (which can exceed CI/CD timeouts or short-lived Terraform runner
  /// credentials). Leave this set to `false` (the default) if downstream
  /// resources or workloads depend on the index being ready to serve queries
  /// immediately after `pulumi up`, or if you want Terraform to fail
  /// synchronously when an asynchronous index build fails.
  final pulumi.Input<bool?>? skipWait,

  /// The fields to push into the index to enable inline data retrieval.
  final pulumi.Input<List<String>?>? storeFields,

  /// [Output only] Update time stamp
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionId': ?collectionId,
      'createTime': ?createTime,
      'dedicatedInfrastructure':
          ?pulumi.Input.mapOptionalInputValue<
            IndexDedicatedInfrastructure,
            Map<String, dynamic>
          >(dedicatedInfrastructure, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'denseScann':
          ?pulumi.Input.mapOptionalInputValue<
            IndexDenseScann,
            Map<String, dynamic>
          >(denseScann, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'distanceMetric': ?distanceMetric,
      'effectiveLabels': ?effectiveLabels,
      'filterFields': ?filterFields,
      'indexField': ?indexField,
      'indexId': ?indexId,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'skipWait': ?skipWait,
      'storeFields': ?storeFields,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionId: pulumi.decodeOptionalInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      dedicatedInfrastructure: pulumi.decodeOptionalObjectInput(
        map['dedicatedInfrastructure'],
        IndexDedicatedInfrastructure.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      denseScann: pulumi.decodeOptionalObjectInput(
        map['denseScann'],
        IndexDenseScann.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      distanceMetric: pulumi.decodeOptionalInput(
        map['distanceMetric'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      filterFields: pulumi.decodeOptionalInput(
        map['filterFields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      indexField: pulumi.decodeOptionalInput(
        map['indexField'],
        pulumi.decodeString,
      ),
      indexId: pulumi.decodeOptionalInput(map['indexId'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      skipWait: pulumi.decodeOptionalInput(map['skipWait'], pulumi.decodeBool),
      storeFields: pulumi.decodeOptionalInput(
        map['storeFields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
