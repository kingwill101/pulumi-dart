// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceConnectionPolicyPscConfig({
  /// List of Projects, Folders, or Organizations from where the Producer instance can be within. For example,
  /// a network administrator can provide both 'organizations/foo' and 'projects/bar' as
  /// allowed_google_producers_resource_hierarchy_levels. This allowlists this network to connect with any Producer
  /// instance within the 'foo' organization or the 'bar' project. By default,
  /// allowedGoogleProducersResourceHierarchyLevel is empty. The format for each
  /// allowedGoogleProducersResourceHierarchyLevel is / where is one of 'projects', 'folders', or 'organizations'
  /// and is either the ID or the number of the resource type. Format for each
  /// allowedGoogleProducersResourceHierarchyLevel value: 'projects/' or 'folders/' or 'organizations/' Eg.
  /// [projects/my-project-id, projects/567, folders/891, organizations/123]
  final pulumi.Input<List<String>?>?
  allowedGoogleProducersResourceHierarchyLevels,

  /// Max number of PSC connections for this policy.
  final pulumi.Input<String?>? limit,

  /// ProducerInstanceLocation is used to specify which authorization mechanism to use to determine which projects
  /// the Producer instance can be within.
  /// Possible values are: `PRODUCER_INSTANCE_LOCATION_UNSPECIFIED`, `CUSTOM_RESOURCE_HIERARCHY_LEVELS`.
  final pulumi.Input<String?>? producerInstanceLocation,

  /// IDs of the subnetworks or fully qualified identifiers for the subnetworks
  required final pulumi.Input<List<String>> subnetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedGoogleProducersResourceHierarchyLevels':
          ?allowedGoogleProducersResourceHierarchyLevels,
      'limit': ?limit,
      'producerInstanceLocation': ?producerInstanceLocation,
      'subnetworks': subnetworks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedGoogleProducersResourceHierarchyLevels: pulumi.decodeOptionalInput(
        map['allowedGoogleProducersResourceHierarchyLevels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeString),
      producerInstanceLocation: pulumi.decodeOptionalInput(
        map['producerInstanceLocation'],
        pulumi.decodeString,
      ),
      subnetworks: pulumi.decodeInput(
        map['subnetworks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
