// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'eks_cluster_properties.dart';

/// {@template pulumi_awsconnector_eks_cluster_args_doc}
/// The set of arguments for EksCluster.
/// {@endtemplate}
/// {@macro pulumi_awsconnector_eks_cluster_args_doc}
class const EksClusterArgs({
  /// The resource-specific properties for this resource.
  final pulumi.Input<EksClusterProperties?>? properties,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            EksClusterProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        EksClusterProperties.fromMap,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
