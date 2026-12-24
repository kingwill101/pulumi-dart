// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_network_service_association_dns_entry.dart';

/// Input properties used for looking up and filtering ServiceNetworkServiceAssociation resources.
class const ServiceNetworkServiceAssociationState({
  /// ARN of the Association.
  final pulumi.Input<String?>? arn,

  /// Account that created the association.
  final pulumi.Input<String?>? createdBy,

  /// Custom domain name of the service.
  final pulumi.Input<String?>? customDomainName,

  /// DNS name of the service.
  final pulumi.Input<List<ServiceNetworkServiceAssociationDnsEntry>?>?
  dnsEntries,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID or Amazon Resource Identifier (ARN) of the service.
  final pulumi.Input<String?>? serviceIdentifier,

  /// ID or Amazon Resource Identifier (ARN) of the service network. You must use the ARN if the resources specified in the operation are in different accounts.
  final pulumi.Input<String?>? serviceNetworkIdentifier,

  /// Operations status. Valid Values are CREATE_IN_PROGRESS | ACTIVE | DELETE_IN_PROGRESS | CREATE_FAILED | DELETE_FAILED
  final pulumi.Input<String?>? status,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdBy': ?createdBy,
      'customDomainName': ?customDomainName,
      'dnsEntries':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceNetworkServiceAssociationDnsEntry>,
            List<Map<String, dynamic>>
          >(
            dnsEntries,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceNetworkServiceAssociationDnsEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'serviceIdentifier': ?serviceIdentifier,
      'serviceNetworkIdentifier': ?serviceNetworkIdentifier,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      customDomainName: pulumi.decodeOptionalInput(
        map['customDomainName'],
        pulumi.decodeString,
      ),
      dnsEntries: pulumi.decodeOptionalInput(
        map['dnsEntries'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceNetworkServiceAssociationDnsEntry.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceIdentifier: pulumi.decodeOptionalInput(
        map['serviceIdentifier'],
        pulumi.decodeString,
      ),
      serviceNetworkIdentifier: pulumi.decodeOptionalInput(
        map['serviceNetworkIdentifier'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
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
