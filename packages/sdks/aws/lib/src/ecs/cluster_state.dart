// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_configuration.dart';
import 'cluster_service_connect_defaults.dart';
import 'cluster_setting.dart';

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// ARN that identifies the cluster.
  final pulumi.Input<String?>? arn,

  /// Execute command configuration for the cluster. See `configuration` Block for details.
  final pulumi.Input<ClusterConfiguration?>? configuration,

  /// Name of the cluster (up to 255 letters, numbers, hyphens, and underscores)
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Default Service Connect namespace. See `serviceConnectDefaults` Block for details.
  final pulumi.Input<ClusterServiceConnectDefaults?>? serviceConnectDefaults,

  /// Configuration block(s) with cluster settings. For example, this can be used to enable CloudWatch Container Insights for a cluster. See `setting` Block for details.
  final pulumi.Input<List<ClusterSetting>?>? settings,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'serviceConnectDefaults':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterServiceConnectDefaults,
            Map<String, dynamic>
          >(serviceConnectDefaults, (value) => value.toMap()),
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterSetting>,
            List<Map<String, dynamic>>
          >(
            settings,
            (value) =>
                pulumi.Input.encodeList<ClusterSetting, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        ClusterConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceConnectDefaults: pulumi.decodeOptionalObjectInput(
        map['serviceConnectDefaults'],
        ClusterServiceConnectDefaults.fromMap,
      ),
      settings: pulumi.decodeOptionalInput(
        map['settings'],
        (value) => pulumi.decodeObjectList(value, ClusterSetting.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
