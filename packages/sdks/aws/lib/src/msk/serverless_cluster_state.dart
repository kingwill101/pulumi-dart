// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'serverless_cluster_client_authentication.dart';
import 'serverless_cluster_vpc_config.dart';

/// Input properties used for looking up and filtering ServerlessCluster resources.
class const ServerlessClusterState({
  /// ARN of the serverless cluster.
  final pulumi.Input<String?>? arn,

  /// One or more DNS names (or IP addresses) and SASL IAM port pairs. For example, `boot-abcdefg.c2.kafka-serverless.eu-central-1.amazonaws.com:9098`. The resource sorts the list alphabetically. AWS may not always return all endpoints so the values may not be stable across applies.
  final pulumi.Input<String?>? bootstrapBrokersSaslIam,

  /// Client authentication information for the serverless cluster. See `clientAuthentication` Block below.
  final pulumi.Input<ServerlessClusterClientAuthentication?>?
  clientAuthentication,

  /// Name of the serverless cluster.
  final pulumi.Input<String?>? clusterName,

  /// UUID of the serverless cluster, for use in IAM policies.
  final pulumi.Input<String?>? clusterUuid,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// VPC configuration information. See `vpcConfig` Block below.
  final pulumi.Input<List<ServerlessClusterVpcConfig>?>? vpcConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'bootstrapBrokersSaslIam': ?bootstrapBrokersSaslIam,
      'clientAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            ServerlessClusterClientAuthentication,
            Map<String, dynamic>
          >(clientAuthentication, (value) => value.toMap()),
      'clusterName': ?clusterName,
      'clusterUuid': ?clusterUuid,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServerlessClusterVpcConfig>,
            List<Map<String, dynamic>>
          >(
            vpcConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ServerlessClusterVpcConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      bootstrapBrokersSaslIam: pulumi.decodeOptionalInput(
        map['bootstrapBrokersSaslIam'],
        pulumi.decodeString,
      ),
      clientAuthentication: pulumi.decodeOptionalObjectInput(
        map['clientAuthentication'],
        ServerlessClusterClientAuthentication.fromMap,
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      clusterUuid: pulumi.decodeOptionalInput(
        map['clusterUuid'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcConfigs: pulumi.decodeOptionalInput(
        map['vpcConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, ServerlessClusterVpcConfig.fromMap),
      ),
    );
  }
}
