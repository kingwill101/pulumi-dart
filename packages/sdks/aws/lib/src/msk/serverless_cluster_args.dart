// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'serverless_cluster_client_authentication.dart';
import 'serverless_cluster_vpc_config.dart';

/// {@template pulumi_msk_serverless_cluster_serverless_cluster_args_doc}
/// The set of arguments for ServerlessCluster.
/// {@endtemplate}
/// {@macro pulumi_msk_serverless_cluster_serverless_cluster_args_doc}
class const ServerlessClusterArgs({
  /// Client authentication information for the serverless cluster. See `clientAuthentication` Block below.
  required final pulumi.Input<ServerlessClusterClientAuthentication>
  clientAuthentication,

  /// Name of the serverless cluster.
  final pulumi.Input<String?>? clusterName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// VPC configuration information. See `vpcConfig` Block below.
  required final pulumi.Input<List<ServerlessClusterVpcConfig>> vpcConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientAuthentication':
          pulumi.Input.mapInputValue<
            ServerlessClusterClientAuthentication,
            Map<String, dynamic>
          >(clientAuthentication, (value) => value.toMap()),
      'clusterName': ?clusterName,
      'region': ?region,
      'tags': ?tags,
      'vpcConfigs':
          pulumi.Input.mapInputValue<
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
      clientAuthentication: pulumi.decodeObjectInput(
        map['clientAuthentication'],
        ServerlessClusterClientAuthentication.fromMap,
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcConfigs: pulumi.decodeInput(
        map['vpcConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, ServerlessClusterVpcConfig.fromMap),
      ),
    );
  }
}
