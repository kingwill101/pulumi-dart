// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_profile_data_boost_isolation_read_only.dart';
import 'app_profile_single_cluster_routing.dart';
import 'app_profile_standard_isolation.dart';

/// Input properties used for looking up and filtering AppProfile resources.
class const AppProfileState({
  /// The unique name of the app profile in the form `[_a-zA-Z0-9][-_.a-zA-Z0-9]*`.
  final pulumi.Input<String?>? appProfileId,

  /// Specifies that this app profile is intended for read-only usage via the Data Boost feature.
  /// Structure is documented below.
  final pulumi.Input<AppProfileDataBoostIsolationReadOnly?>?
  dataBoostIsolationReadOnly,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Long form description of the use case for this app profile.
  final pulumi.Input<String?>? description,

  /// If true, ignore safety checks when deleting/updating the app profile.
  final pulumi.Input<bool?>? ignoreWarnings,

  /// The name of the instance to create the app profile within.
  final pulumi.Input<String?>? instance,

  /// The set of clusters to route to. The order is ignored; clusters will be tried in order of distance. If left empty, all clusters are eligible.
  final pulumi.Input<List<String>?>? multiClusterRoutingClusterIds,

  /// If true, read/write requests are routed to the nearest cluster in the instance, and will fail over to the nearest cluster that is available
  /// in the event of transient errors or delays. Clusters in a region are considered equidistant. Choosing this option sacrifices read-your-writes
  /// consistency to improve availability.
  final pulumi.Input<bool?>? multiClusterRoutingUseAny,

  /// The unique name of the requested app profile. Values are of the form `projects/&lt;project&gt;/instances/&lt;instance&gt;/appProfiles/&lt;appProfileId&gt;`.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Must be used with multi-cluster routing. If true, then this app profile will use row affinity sticky routing. With row affinity, Bigtable will route single row key requests based on the row key, rather than randomly. Instead, each row key will be assigned to a cluster by Cloud Bigtable, and will stick to that cluster. Choosing this option improves read-your-writes consistency for most requests under most circumstances, without sacrificing availability. Consistency is not guaranteed, as requests may still fail over between clusters in the event of errors or latency.
  final pulumi.Input<bool?>? rowAffinity,

  /// Use a single-cluster routing policy.
  /// Structure is documented below.
  final pulumi.Input<AppProfileSingleClusterRouting?>? singleClusterRouting,

  /// The standard options used for isolating this app profile's traffic from other use cases.
  /// Structure is documented below.
  final pulumi.Input<AppProfileStandardIsolation?>? standardIsolation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appProfileId': ?appProfileId,
      'dataBoostIsolationReadOnly':
          ?pulumi.Input.mapOptionalInputValue<
            AppProfileDataBoostIsolationReadOnly,
            Map<String, dynamic>
          >(dataBoostIsolationReadOnly, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'ignoreWarnings': ?ignoreWarnings,
      'instance': ?instance,
      'multiClusterRoutingClusterIds': ?multiClusterRoutingClusterIds,
      'multiClusterRoutingUseAny': ?multiClusterRoutingUseAny,
      'name': ?name,
      'project': ?project,
      'rowAffinity': ?rowAffinity,
      'singleClusterRouting':
          ?pulumi.Input.mapOptionalInputValue<
            AppProfileSingleClusterRouting,
            Map<String, dynamic>
          >(singleClusterRouting, (value) => value.toMap()),
      'standardIsolation':
          ?pulumi.Input.mapOptionalInputValue<
            AppProfileStandardIsolation,
            Map<String, dynamic>
          >(standardIsolation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appProfileId: pulumi.decodeOptionalInput(
        map['appProfileId'],
        pulumi.decodeString,
      ),
      dataBoostIsolationReadOnly: pulumi.decodeOptionalObjectInput(
        map['dataBoostIsolationReadOnly'],
        AppProfileDataBoostIsolationReadOnly.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ignoreWarnings: pulumi.decodeOptionalInput(
        map['ignoreWarnings'],
        pulumi.decodeBool,
      ),
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      multiClusterRoutingClusterIds: pulumi.decodeOptionalInput(
        map['multiClusterRoutingClusterIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      multiClusterRoutingUseAny: pulumi.decodeOptionalInput(
        map['multiClusterRoutingUseAny'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rowAffinity: pulumi.decodeOptionalInput(
        map['rowAffinity'],
        pulumi.decodeBool,
      ),
      singleClusterRouting: pulumi.decodeOptionalObjectInput(
        map['singleClusterRouting'],
        AppProfileSingleClusterRouting.fromMap,
      ),
      standardIsolation: pulumi.decodeOptionalObjectInput(
        map['standardIsolation'],
        AppProfileStandardIsolation.fromMap,
      ),
    );
  }
}
