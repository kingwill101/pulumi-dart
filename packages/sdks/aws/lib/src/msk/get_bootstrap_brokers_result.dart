// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getBootstrapBrokers.
class const GetBootstrapBrokersResult({
  /// Comma separated list of one or more hostname:port pairs of kafka brokers suitable to bootstrap connectivity to the kafka cluster.
  final String? bootstrapBrokers,

  /// One or more IPv6 DNS names (or IP addresses) and plaintext port pairs for clusters configured with DUAL network type.
  final String? bootstrapBrokersIpv6,

  /// One or more DNS names (or IP addresses) and SASL IAM port pairs.
  final String? bootstrapBrokersPublicSaslIam,

  /// One or more DNS names (or IP addresses) and SASL SCRAM port pairs.
  final String? bootstrapBrokersPublicSaslScram,

  /// One or more DNS names (or IP addresses) and TLS port pairs.
  final String? bootstrapBrokersPublicTls,

  /// One or more DNS names (or IP addresses) and SASL IAM port pairs.
  final String? bootstrapBrokersSaslIam,

  /// One or more IPv6 DNS names (or IP addresses) and SASL IAM port pairs for clusters configured with DUAL network type.
  final String? bootstrapBrokersSaslIamIpv6,

  /// One or more DNS names (or IP addresses) and SASL SCRAM port pairs.
  final String? bootstrapBrokersSaslScram,

  /// One or more IPv6 DNS names (or IP addresses) and SASL SCRAM port pairs for clusters configured with DUAL network type.
  final String? bootstrapBrokersSaslScramIpv6,

  /// One or more DNS names (or IP addresses) and TLS port pairs.
  final String? bootstrapBrokersTls,

  /// One or more IPv6 DNS names (or IP addresses) and TLS port pairs for clusters configured with DUAL network type.
  final String? bootstrapBrokersTlsIpv6,

  /// One or more DNS names (or IP addresses) and SASL IAM port pairs for VPC connectivity.
  final String? bootstrapBrokersVpcConnectivitySaslIam,

  /// One or more DNS names (or IP addresses) and SASL SCRAM port pairs for VPC connectivity.
  final String? bootstrapBrokersVpcConnectivitySaslScram,

  /// One or more DNS names (or IP addresses) and TLS port pairs for VPC connectivity.
  final String? bootstrapBrokersVpcConnectivityTls,
  final String? clusterArn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootstrapBrokers': ?bootstrapBrokers,
      'bootstrapBrokersIpv6': ?bootstrapBrokersIpv6,
      'bootstrapBrokersPublicSaslIam': ?bootstrapBrokersPublicSaslIam,
      'bootstrapBrokersPublicSaslScram': ?bootstrapBrokersPublicSaslScram,
      'bootstrapBrokersPublicTls': ?bootstrapBrokersPublicTls,
      'bootstrapBrokersSaslIam': ?bootstrapBrokersSaslIam,
      'bootstrapBrokersSaslIamIpv6': ?bootstrapBrokersSaslIamIpv6,
      'bootstrapBrokersSaslScram': ?bootstrapBrokersSaslScram,
      'bootstrapBrokersSaslScramIpv6': ?bootstrapBrokersSaslScramIpv6,
      'bootstrapBrokersTls': ?bootstrapBrokersTls,
      'bootstrapBrokersTlsIpv6': ?bootstrapBrokersTlsIpv6,
      'bootstrapBrokersVpcConnectivitySaslIam':
          ?bootstrapBrokersVpcConnectivitySaslIam,
      'bootstrapBrokersVpcConnectivitySaslScram':
          ?bootstrapBrokersVpcConnectivitySaslScram,
      'bootstrapBrokersVpcConnectivityTls': ?bootstrapBrokersVpcConnectivityTls,
      'clusterArn': ?clusterArn,
      'id': ?id,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bootstrapBrokers: pulumi.decodeOptional(
        map['bootstrapBrokers'],
        pulumi.decodeString,
      ),
      bootstrapBrokersIpv6: pulumi.decodeOptional(
        map['bootstrapBrokersIpv6'],
        pulumi.decodeString,
      ),
      bootstrapBrokersPublicSaslIam: pulumi.decodeOptional(
        map['bootstrapBrokersPublicSaslIam'],
        pulumi.decodeString,
      ),
      bootstrapBrokersPublicSaslScram: pulumi.decodeOptional(
        map['bootstrapBrokersPublicSaslScram'],
        pulumi.decodeString,
      ),
      bootstrapBrokersPublicTls: pulumi.decodeOptional(
        map['bootstrapBrokersPublicTls'],
        pulumi.decodeString,
      ),
      bootstrapBrokersSaslIam: pulumi.decodeOptional(
        map['bootstrapBrokersSaslIam'],
        pulumi.decodeString,
      ),
      bootstrapBrokersSaslIamIpv6: pulumi.decodeOptional(
        map['bootstrapBrokersSaslIamIpv6'],
        pulumi.decodeString,
      ),
      bootstrapBrokersSaslScram: pulumi.decodeOptional(
        map['bootstrapBrokersSaslScram'],
        pulumi.decodeString,
      ),
      bootstrapBrokersSaslScramIpv6: pulumi.decodeOptional(
        map['bootstrapBrokersSaslScramIpv6'],
        pulumi.decodeString,
      ),
      bootstrapBrokersTls: pulumi.decodeOptional(
        map['bootstrapBrokersTls'],
        pulumi.decodeString,
      ),
      bootstrapBrokersTlsIpv6: pulumi.decodeOptional(
        map['bootstrapBrokersTlsIpv6'],
        pulumi.decodeString,
      ),
      bootstrapBrokersVpcConnectivitySaslIam: pulumi.decodeOptional(
        map['bootstrapBrokersVpcConnectivitySaslIam'],
        pulumi.decodeString,
      ),
      bootstrapBrokersVpcConnectivitySaslScram: pulumi.decodeOptional(
        map['bootstrapBrokersVpcConnectivitySaslScram'],
        pulumi.decodeString,
      ),
      bootstrapBrokersVpcConnectivityTls: pulumi.decodeOptional(
        map['bootstrapBrokersVpcConnectivityTls'],
        pulumi.decodeString,
      ),
      clusterArn: pulumi.decodeOptional(map['clusterArn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
