// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'networking_config_composer_v1beta1.dart';
import 'private_cluster_config_composer_v1beta1.dart';

/// The configuration information for configuring a Private IP Cloud Composer environment.
class const PrivateEnvironmentConfigComposerV1beta1({
  /// Optional. When specified, the environment will use Private Service Connect instead of VPC peerings to connect to Cloud SQL in the Tenant Project, and the PSC endpoint in the Customer Project will use an IP address from this subnetwork.
  final pulumi.Input<String?>? cloudComposerConnectionSubnetwork,

  /// Optional. The CIDR block from which IP range for Cloud Composer Network in tenant project will be reserved. Needs to be disjoint from private_cluster_config.master_ipv4_cidr_block and cloud_sql_ipv4_cidr_block. This field is supported for Cloud Composer environments in versions composer-2.*.*-airflow-*.*.* and newer.
  final pulumi.Input<String?>? cloudComposerNetworkIpv4CidrBlock,

  /// Optional. The CIDR block from which IP range in tenant project will be reserved for Cloud SQL. Needs to be disjoint from web_server_ipv4_cidr_block
  final pulumi.Input<String?>? cloudSqlIpv4CidrBlock,

  /// Optional. If `true`, a Private IP Cloud Composer environment is created. If this field is set to true, `IPAllocationPolicy.use_ip_aliases` must be set to true for Cloud Composer environments in versions composer-1.*.*-airflow-*.*.*.
  final pulumi.Input<bool?>? enablePrivateEnvironment,

  /// Optional. When enabled, IPs from public (non-RFC1918) ranges can be used for `IPAllocationPolicy.cluster_ipv4_cidr_block` and `IPAllocationPolicy.service_ipv4_cidr_block`.
  final pulumi.Input<bool?>? enablePrivatelyUsedPublicIps,

  /// Optional. Configuration for the network connections configuration in the environment.
  final pulumi.Input<NetworkingConfigComposerV1beta1?>? networkingConfig,

  /// Optional. Configuration for the private GKE cluster for a Private IP Cloud Composer environment.
  final pulumi.Input<PrivateClusterConfigComposerV1beta1?>?
  privateClusterConfig,

  /// Optional. The CIDR block from which IP range for web server will be reserved. Needs to be disjoint from private_cluster_config.master_ipv4_cidr_block and cloud_sql_ipv4_cidr_block. This field is supported for Cloud Composer environments in versions composer-1.*.*-airflow-*.*.*.
  final pulumi.Input<String?>? webServerIpv4CidrBlock,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudComposerConnectionSubnetwork': ?cloudComposerConnectionSubnetwork,
      'cloudComposerNetworkIpv4CidrBlock': ?cloudComposerNetworkIpv4CidrBlock,
      'cloudSqlIpv4CidrBlock': ?cloudSqlIpv4CidrBlock,
      'enablePrivateEnvironment': ?enablePrivateEnvironment,
      'enablePrivatelyUsedPublicIps': ?enablePrivatelyUsedPublicIps,
      'networkingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkingConfigComposerV1beta1,
            Map<String, dynamic>
          >(networkingConfig, (value) => value.toMap()),
      'privateClusterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateClusterConfigComposerV1beta1,
            Map<String, dynamic>
          >(privateClusterConfig, (value) => value.toMap()),
      'webServerIpv4CidrBlock': ?webServerIpv4CidrBlock,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudComposerConnectionSubnetwork: pulumi.decodeOptionalInput(
        map['cloudComposerConnectionSubnetwork'],
        pulumi.decodeString,
      ),
      cloudComposerNetworkIpv4CidrBlock: pulumi.decodeOptionalInput(
        map['cloudComposerNetworkIpv4CidrBlock'],
        pulumi.decodeString,
      ),
      cloudSqlIpv4CidrBlock: pulumi.decodeOptionalInput(
        map['cloudSqlIpv4CidrBlock'],
        pulumi.decodeString,
      ),
      enablePrivateEnvironment: pulumi.decodeOptionalInput(
        map['enablePrivateEnvironment'],
        pulumi.decodeBool,
      ),
      enablePrivatelyUsedPublicIps: pulumi.decodeOptionalInput(
        map['enablePrivatelyUsedPublicIps'],
        pulumi.decodeBool,
      ),
      networkingConfig: pulumi.decodeOptionalObjectInput(
        map['networkingConfig'],
        NetworkingConfigComposerV1beta1.fromMap,
      ),
      privateClusterConfig: pulumi.decodeOptionalObjectInput(
        map['privateClusterConfig'],
        PrivateClusterConfigComposerV1beta1.fromMap,
      ),
      webServerIpv4CidrBlock: pulumi.decodeOptionalInput(
        map['webServerIpv4CidrBlock'],
        pulumi.decodeString,
      ),
    );
  }
}
