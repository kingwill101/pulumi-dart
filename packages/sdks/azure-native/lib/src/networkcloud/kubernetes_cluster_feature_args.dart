// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'string_key_value_pair.dart';

/// {@template pulumi_networkcloud_kubernetes_cluster_feature_args_doc}
/// The set of arguments for KubernetesClusterFeature.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_kubernetes_cluster_feature_args_doc}
class const KubernetesClusterFeatureArgs({
  /// The name of the feature.
  final pulumi.Input<String?>? featureName,

  /// The name of the Kubernetes cluster.
  required final pulumi.Input<String> kubernetesClusterName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The configured options for the feature.
  final pulumi.Input<List<StringKeyValuePair>?>? options,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureName': ?featureName,
      'kubernetesClusterName': kubernetesClusterName,
      'location': ?location,
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            List<StringKeyValuePair>,
            List<Map<String, dynamic>>
          >(
            options,
            (value) =>
                pulumi.Input.encodeList<
                  StringKeyValuePair,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureName: pulumi.decodeOptionalInput(
        map['featureName'],
        pulumi.decodeString,
      ),
      kubernetesClusterName: pulumi.decodeInput(
        map['kubernetesClusterName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      options: pulumi.decodeOptionalInput(
        map['options'],
        (value) => pulumi.decodeObjectList(value, StringKeyValuePair.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
