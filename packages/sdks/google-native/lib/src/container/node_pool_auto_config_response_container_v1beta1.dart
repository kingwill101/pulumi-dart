// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_tags_response_container_v1beta1.dart';
import 'resource_manager_tags_response_container_v1beta1.dart';

/// node pool configs that apply to all auto-provisioned node pools in autopilot clusters and node auto-provisioning enabled clusters
class const NodePoolAutoConfigResponseContainerV1beta1({
  /// The list of instance tags applied to all nodes. Tags are used to identify valid sources or targets for network firewalls and are specified by the client during cluster creation. Each tag within the list must comply with RFC1035.
  required final pulumi.Input<NetworkTagsResponseContainerV1beta1> networkTags,

  /// Resource manager tag keys and values to be attached to the nodes for managing Compute Engine firewalls using Network Firewall Policies.
  required final pulumi.Input<ResourceManagerTagsResponseContainerV1beta1>
  resourceManagerTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkTags':
          pulumi.Input.mapInputValue<
            NetworkTagsResponseContainerV1beta1,
            Map<String, dynamic>
          >(networkTags, (value) => value.toMap()),
      'resourceManagerTags':
          pulumi.Input.mapInputValue<
            ResourceManagerTagsResponseContainerV1beta1,
            Map<String, dynamic>
          >(resourceManagerTags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkTags: pulumi.decodeObjectInput(
        map['networkTags'],
        NetworkTagsResponseContainerV1beta1.fromMap,
      ),
      resourceManagerTags: pulumi.decodeObjectInput(
        map['resourceManagerTags'],
        ResourceManagerTagsResponseContainerV1beta1.fromMap,
      ),
    );
  }
}
