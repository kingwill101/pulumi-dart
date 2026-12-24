// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_endpoint_associations_association_dns_entry.dart';
import 'get_endpoint_associations_association_private_dns_entry.dart';

class const GetEndpointAssociationsAssociation({
  /// Accessibility of the resource.
  required final pulumi.Input<String> associatedResourceAccessibility,

  /// ARN of the resource for this association.
  required final pulumi.Input<String> associatedResourceArn,

  /// DNS entries for the Association. DNS entry blocks are documented below.
  required final pulumi.Input<List<GetEndpointAssociationsAssociationDnsEntry>>
  dnsEntries,
  required final pulumi.Input<String> id,

  /// DNS entries for the Association. Private DNS entry blocks are documented below.
  required final pulumi.Input<
    List<GetEndpointAssociationsAssociationPrivateDnsEntry>
  >
  privateDnsEntries,

  /// ARN of the Resource Group if the Resource is a member of a group.
  required final pulumi.Input<String> resourceConfigurationGroupArn,

  /// Service Network ARN. Applicable for endpoints of type `ServiceNetwork`.
  required final pulumi.Input<String> serviceNetworkArn,

  /// Service Network Name. Applicable for endpoints of type `ServiceNetwork`.
  required final pulumi.Input<String> serviceNetworkName,

  /// Tags of the association.
  required final pulumi.Input<Map<String, String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedResourceAccessibility': associatedResourceAccessibility,
      'associatedResourceArn': associatedResourceArn,
      'dnsEntries':
          pulumi.Input.mapInputValue<
            List<GetEndpointAssociationsAssociationDnsEntry>,
            List<Map<String, dynamic>>
          >(
            dnsEntries,
            (value) =>
                pulumi.Input.encodeList<
                  GetEndpointAssociationsAssociationDnsEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'privateDnsEntries':
          pulumi.Input.mapInputValue<
            List<GetEndpointAssociationsAssociationPrivateDnsEntry>,
            List<Map<String, dynamic>>
          >(
            privateDnsEntries,
            (value) =>
                pulumi.Input.encodeList<
                  GetEndpointAssociationsAssociationPrivateDnsEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceConfigurationGroupArn': resourceConfigurationGroupArn,
      'serviceNetworkArn': serviceNetworkArn,
      'serviceNetworkName': serviceNetworkName,
      'tags': tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedResourceAccessibility: pulumi.decodeInput(
        map['associatedResourceAccessibility'],
        pulumi.decodeString,
      ),
      associatedResourceArn: pulumi.decodeInput(
        map['associatedResourceArn'],
        pulumi.decodeString,
      ),
      dnsEntries: pulumi.decodeInput(
        map['dnsEntries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEndpointAssociationsAssociationDnsEntry.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      privateDnsEntries: pulumi.decodeInput(
        map['privateDnsEntries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEndpointAssociationsAssociationPrivateDnsEntry.fromMap,
        ),
      ),
      resourceConfigurationGroupArn: pulumi.decodeInput(
        map['resourceConfigurationGroupArn'],
        pulumi.decodeString,
      ),
      serviceNetworkArn: pulumi.decodeInput(
        map['serviceNetworkArn'],
        pulumi.decodeString,
      ),
      serviceNetworkName: pulumi.decodeInput(
        map['serviceNetworkName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
