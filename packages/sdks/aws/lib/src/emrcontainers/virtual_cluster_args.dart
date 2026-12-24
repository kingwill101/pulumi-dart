// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_cluster_container_provider.dart';

/// {@template pulumi_emrcontainers_virtual_cluster_virtual_cluster_args_doc}
/// The set of arguments for VirtualCluster.
/// {@endtemplate}
/// {@macro pulumi_emrcontainers_virtual_cluster_virtual_cluster_args_doc}
class const VirtualClusterArgs({
  /// Configuration block for the container provider associated with your cluster.
  required final pulumi.Input<VirtualClusterContainerProvider>
  containerProvider,

  /// Name of the virtual cluster.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerProvider':
          pulumi.Input.mapInputValue<
            VirtualClusterContainerProvider,
            Map<String, dynamic>
          >(containerProvider, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerProvider: pulumi.decodeObjectInput(
        map['containerProvider'],
        VirtualClusterContainerProvider.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
