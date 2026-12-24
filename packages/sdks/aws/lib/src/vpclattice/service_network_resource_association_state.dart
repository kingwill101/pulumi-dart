// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_network_resource_association_dns_entry.dart';
import 'service_network_resource_association_timeouts.dart';

/// Input properties used for looking up and filtering ServiceNetworkResourceAssociation resources.
class const ServiceNetworkResourceAssociationState({
  /// ARN of the Service Network Resource Association.
  final pulumi.Input<String?>? arn,

  /// DNS entry of the association in the service network.
  final pulumi.Input<List<ServiceNetworkResourceAssociationDnsEntry>?>?
  dnsEntries,

  /// Boolean indicating whether private DNS is enabled for the service network resource association. Defaults to `false`. When set to `true`, the resource configuration identified by `resourceConfigurationIdentifier` must have a custom domain name or a group domain for private DNS.
  final pulumi.Input<bool?>? privateDnsEnabled,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier of Resource Configuration to associate to the Service Network.
  final pulumi.Input<String?>? resourceConfigurationIdentifier,

  /// Identifier of the Service Network to associate the Resource to.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? serviceNetworkIdentifier,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ServiceNetworkResourceAssociationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'dnsEntries':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceNetworkResourceAssociationDnsEntry>,
            List<Map<String, dynamic>>
          >(
            dnsEntries,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceNetworkResourceAssociationDnsEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateDnsEnabled': ?privateDnsEnabled,
      'region': ?region,
      'resourceConfigurationIdentifier': ?resourceConfigurationIdentifier,
      'serviceNetworkIdentifier': ?serviceNetworkIdentifier,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceNetworkResourceAssociationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      dnsEntries: pulumi.decodeOptionalInput(
        map['dnsEntries'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceNetworkResourceAssociationDnsEntry.fromMap,
        ),
      ),
      privateDnsEnabled: pulumi.decodeOptionalInput(
        map['privateDnsEnabled'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceConfigurationIdentifier: pulumi.decodeOptionalInput(
        map['resourceConfigurationIdentifier'],
        pulumi.decodeString,
      ),
      serviceNetworkIdentifier: pulumi.decodeOptionalInput(
        map['serviceNetworkIdentifier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ServiceNetworkResourceAssociationTimeouts.fromMap,
      ),
    );
  }
}
