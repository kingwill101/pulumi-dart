// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_tags_container_v1beta1.dart';
import 'resource_manager_tags_container_v1beta1.dart';

/// node pool configs that apply to all auto-provisioned node pools in autopilot clusters and node auto-provisioning enabled clusters
class const NodePoolAutoConfigContainerV1beta1({
  /// The list of instance tags applied to all nodes. Tags are used to identify valid sources or targets for network firewalls and are specified by the client during cluster creation. Each tag within the list must comply with RFC1035.
  final pulumi.Input<NetworkTagsContainerV1beta1?>? networkTags,

  /// Resource manager tag keys and values to be attached to the nodes for managing Compute Engine firewalls using Network Firewall Policies.
  final pulumi.Input<ResourceManagerTagsContainerV1beta1?>? resourceManagerTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkTags':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkTagsContainerV1beta1,
            Map<String, dynamic>
          >(networkTags, (value) => value.toMap()),
      'resourceManagerTags':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceManagerTagsContainerV1beta1,
            Map<String, dynamic>
          >(resourceManagerTags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkTags: pulumi.decodeOptionalObjectInput(
        map['networkTags'],
        NetworkTagsContainerV1beta1.fromMap,
      ),
      resourceManagerTags: pulumi.decodeOptionalObjectInput(
        map['resourceManagerTags'],
        ResourceManagerTagsContainerV1beta1.fromMap,
      ),
    );
  }
}
