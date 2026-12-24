// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_target_other_cloud_target_filter_collection.dart';
import 'prevention_discovery_config_target_other_cloud_target_filter_single_resource.dart';

class const PreventionDiscoveryConfigTargetOtherCloudTargetFilter({
  /// A collection of resources for this filter to apply to.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDiscoveryConfigTargetOtherCloudTargetFilterCollection?
  >?
  collection,

  /// Match discovery resources not covered by any other filter.
  final pulumi.Input<Map<String, dynamic>?>? others,

  /// The resource to scan. Configs using this filter can only have one target (the target with this single resource reference).
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDiscoveryConfigTargetOtherCloudTargetFilterSingleResource?
  >?
  singleResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collection':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigTargetOtherCloudTargetFilterCollection,
            Map<String, dynamic>
          >(collection, (value) => value.toMap()),
      'others': ?others,
      'singleResource':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigTargetOtherCloudTargetFilterSingleResource,
            Map<String, dynamic>
          >(singleResource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collection: pulumi.decodeOptionalObjectInput(
        map['collection'],
        PreventionDiscoveryConfigTargetOtherCloudTargetFilterCollection.fromMap,
      ),
      others: pulumi.decodeOptionalInput(
        map['others'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      singleResource: pulumi.decodeOptionalObjectInput(
        map['singleResource'],
        PreventionDiscoveryConfigTargetOtherCloudTargetFilterSingleResource
            .fromMap,
      ),
    );
  }
}
