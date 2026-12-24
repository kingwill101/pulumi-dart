// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_config_response.dart';
import 'certificate.dart';
import 'cluster_health.dart';
import 'cluster_status_enum_value.dart';
import 'connector_config_response.dart';
import 'encryption_config.dart';
import 'identity.dart';
import 'kubernetes_network_config_response.dart';
import 'logging.dart';
import 'outpost_config_response.dart';
import 'vpc_config_response.dart';

/// Definition of awsEksCluster
class const AwsEksClusterProperties({
  /// &lt;p&gt;The access configuration for the cluster.&lt;/p&gt;
  final pulumi.Input<AccessConfigResponse?>? accessConfig,

  /// &lt;p&gt;The Amazon Resource Name (ARN) of the cluster.&lt;/p&gt;
  final pulumi.Input<String?>? arn,

  /// &lt;p&gt;The &lt;code&gt;certificate-authority-data&lt;/code&gt; for your cluster.&lt;/p&gt;
  final pulumi.Input<Certificate?>? certificateAuthority,

  /// &lt;p&gt;A unique, case-sensitive identifier that you provide to ensure the idempotency of the request.&lt;/p&gt;
  final pulumi.Input<String?>? clientRequestToken,

  /// &lt;p&gt;The configuration used to connect to a cluster for registration.&lt;/p&gt;
  final pulumi.Input<ConnectorConfigResponse?>? connectorConfig,

  /// &lt;p&gt;The Unix epoch timestamp at object creation.&lt;/p&gt;
  final pulumi.Input<String?>? createdAt,

  /// &lt;p&gt;The encryption configuration for the cluster.&lt;/p&gt;
  final pulumi.Input<List<EncryptionConfig>?>? encryptionConfig,

  /// &lt;p&gt;The endpoint for your Kubernetes API server.&lt;/p&gt;
  final pulumi.Input<String?>? endpoint,

  /// &lt;p&gt;An object representing the health of your local Amazon EKS cluster on an Amazon Web Services Outpost. This object isn't available for clusters on the Amazon Web Services cloud.&lt;/p&gt;
  final pulumi.Input<ClusterHealth?>? health,

  /// &lt;p&gt;The ID of your local Amazon EKS cluster on an Amazon Web Services Outpost. This property isn't available for an Amazon EKS cluster on the Amazon Web Services cloud.&lt;/p&gt;
  final pulumi.Input<String?>? id,

  /// &lt;p&gt;The identity provider information for the cluster.&lt;/p&gt;
  final pulumi.Input<Identity?>? identity,

  /// &lt;p&gt;The Kubernetes network configuration for the cluster.&lt;/p&gt;
  final pulumi.Input<KubernetesNetworkConfigResponse?>? kubernetesNetworkConfig,

  /// &lt;p&gt;The logging configuration for your cluster.&lt;/p&gt;
  final pulumi.Input<Logging?>? logging,

  /// &lt;p&gt;The name of your cluster.&lt;/p&gt;
  final pulumi.Input<String?>? name,

  /// &lt;p&gt;An object representing the configuration of your local Amazon EKS cluster on an Amazon Web Services Outpost. This object isn't available for clusters on the Amazon Web Services cloud.&lt;/p&gt;
  final pulumi.Input<OutpostConfigResponse?>? outpostConfig,

  /// &lt;p&gt;The platform version of your Amazon EKS cluster. For more information about clusters deployed on the Amazon Web Services Cloud, see &lt;a href='https://docs.aws.amazon.com/eks/latest/userguide/platform-versions.html'&gt;Platform versions&lt;/a&gt; in the &lt;i&gt; &lt;i&gt;Amazon EKS User Guide&lt;/i&gt; &lt;/i&gt;. For more information about local clusters deployed on an Outpost, see &lt;a href='https://docs.aws.amazon.com/eks/latest/userguide/eks-outposts-platform-versions.html'&gt;Amazon EKS local cluster platform versions&lt;/a&gt; in the &lt;i&gt; &lt;i&gt;Amazon EKS User Guide&lt;/i&gt; &lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<String?>? platformVersion,

  /// &lt;p&gt;The VPC configuration used by the cluster control plane. Amazon EKS VPC resources have specific requirements to work properly with Kubernetes. For more information, see &lt;a href='https://docs.aws.amazon.com/eks/latest/userguide/network_reqs.html'&gt;Cluster VPC considerations&lt;/a&gt; and &lt;a href='https://docs.aws.amazon.com/eks/latest/userguide/sec-group-reqs.html'&gt;Cluster security group considerations&lt;/a&gt; in the &lt;i&gt;Amazon EKS User Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<VpcConfigResponse?>? resourcesVpcConfig,

  /// &lt;p&gt;The Amazon Resource Name (ARN) of the IAM role that provides permissions for the Kubernetes control plane to make calls to Amazon Web Services API operations on your behalf.&lt;/p&gt;
  final pulumi.Input<String?>? roleArn,

  /// &lt;p&gt;The current status of the cluster.&lt;/p&gt;
  final pulumi.Input<ClusterStatusEnumValue?>? status,

  /// &lt;p&gt;Metadata that assists with categorization and organization. Each tag consists of a key and an optional value. You define both. Tags don't propagate to any other cluster or Amazon Web Services resources.&lt;/p&gt;
  final pulumi.Input<Map<String, String>?>? tags,

  /// &lt;p&gt;The Kubernetes server version for the cluster.&lt;/p&gt;
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AccessConfigResponse,
            Map<String, dynamic>
          >(accessConfig, (value) => value.toMap()),
      'arn': ?arn,
      'certificateAuthority':
          ?pulumi.Input.mapOptionalInputValue<
            Certificate,
            Map<String, dynamic>
          >(certificateAuthority, (value) => value.toMap()),
      'clientRequestToken': ?clientRequestToken,
      'connectorConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorConfigResponse,
            Map<String, dynamic>
          >(connectorConfig, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'encryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            List<EncryptionConfig>,
            List<Map<String, dynamic>>
          >(
            encryptionConfig,
            (value) =>
                pulumi.Input.encodeList<EncryptionConfig, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'endpoint': ?endpoint,
      'health':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterHealth,
            Map<String, dynamic>
          >(health, (value) => value.toMap()),
      'id': ?id,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'kubernetesNetworkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesNetworkConfigResponse,
            Map<String, dynamic>
          >(kubernetesNetworkConfig, (value) => value.toMap()),
      'logging':
          ?pulumi.Input.mapOptionalInputValue<Logging, Map<String, dynamic>>(
            logging,
            (value) => value.toMap(),
          ),
      'name': ?name,
      'outpostConfig':
          ?pulumi.Input.mapOptionalInputValue<
            OutpostConfigResponse,
            Map<String, dynamic>
          >(outpostConfig, (value) => value.toMap()),
      'platformVersion': ?platformVersion,
      'resourcesVpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VpcConfigResponse,
            Map<String, dynamic>
          >(resourcesVpcConfig, (value) => value.toMap()),
      'roleArn': ?roleArn,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterStatusEnumValue,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessConfig: pulumi.decodeOptionalObjectInput(
        map['accessConfig'],
        AccessConfigResponse.fromMap,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      certificateAuthority: pulumi.decodeOptionalObjectInput(
        map['certificateAuthority'],
        Certificate.fromMap,
      ),
      clientRequestToken: pulumi.decodeOptionalInput(
        map['clientRequestToken'],
        pulumi.decodeString,
      ),
      connectorConfig: pulumi.decodeOptionalObjectInput(
        map['connectorConfig'],
        ConnectorConfigResponse.fromMap,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      encryptionConfig: pulumi.decodeOptionalInput(
        map['encryptionConfig'],
        (value) => pulumi.decodeObjectList(value, EncryptionConfig.fromMap),
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      health: pulumi.decodeOptionalObjectInput(
        map['health'],
        ClusterHealth.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      kubernetesNetworkConfig: pulumi.decodeOptionalObjectInput(
        map['kubernetesNetworkConfig'],
        KubernetesNetworkConfigResponse.fromMap,
      ),
      logging: pulumi.decodeOptionalObjectInput(
        map['logging'],
        Logging.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outpostConfig: pulumi.decodeOptionalObjectInput(
        map['outpostConfig'],
        OutpostConfigResponse.fromMap,
      ),
      platformVersion: pulumi.decodeOptionalInput(
        map['platformVersion'],
        pulumi.decodeString,
      ),
      resourcesVpcConfig: pulumi.decodeOptionalObjectInput(
        map['resourcesVpcConfig'],
        VpcConfigResponse.fromMap,
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        ClusterStatusEnumValue.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
