// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_verified_access_trust_provider.dart';

/// Input properties used for looking up and filtering Instance resources.
class const InstanceState({
  /// Custom subdomain for the CIDR endpoints.
  final pulumi.Input<String?>? cidrEndpointsCustomSubdomain,

  /// Time that the Verified Access Instance was created.
  final pulumi.Input<String?>? creationTime,

  /// Description for the AWS Verified Access Instance.
  final pulumi.Input<String?>? description,

  /// Whether to enable support for Federal Information Processing Standards (FIPS) on the AWS Verified Access Instance.
  final pulumi.Input<bool?>? fipsEnabled,

  /// Time that the Verified Access Instance was last updated.
  final pulumi.Input<String?>? lastUpdatedTime,

  /// List of DNS names servers that clients can use to connect to the Verified Access Instance.
  final pulumi.Input<List<String>?>? nameServers,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// One or more blocks providing information about the AWS Verified Access Trust Providers. See verifiedAccessTrustProviders below for details.
  final pulumi.Input<List<InstanceVerifiedAccessTrustProvider>?>?
  verifiedAccessTrustProviders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrEndpointsCustomSubdomain': ?cidrEndpointsCustomSubdomain,
      'creationTime': ?creationTime,
      'description': ?description,
      'fipsEnabled': ?fipsEnabled,
      'lastUpdatedTime': ?lastUpdatedTime,
      'nameServers': ?nameServers,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'verifiedAccessTrustProviders':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceVerifiedAccessTrustProvider>,
            List<Map<String, dynamic>>
          >(
            verifiedAccessTrustProviders,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceVerifiedAccessTrustProvider,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrEndpointsCustomSubdomain: pulumi.decodeOptionalInput(
        map['cidrEndpointsCustomSubdomain'],
        pulumi.decodeString,
      ),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fipsEnabled: pulumi.decodeOptionalInput(
        map['fipsEnabled'],
        pulumi.decodeBool,
      ),
      lastUpdatedTime: pulumi.decodeOptionalInput(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      nameServers: pulumi.decodeOptionalInput(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      verifiedAccessTrustProviders: pulumi.decodeOptionalInput(
        map['verifiedAccessTrustProviders'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceVerifiedAccessTrustProvider.fromMap,
        ),
      ),
    );
  }
}
