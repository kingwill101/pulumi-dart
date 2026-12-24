// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_network_service_associations_item_dns_entry.dart';

class const GetServiceNetworkServiceAssociationsItem({
  /// ARN of the association.
  required final pulumi.Input<String> arn,

  /// Date and time the association was created, in RFC 3339 format.
  required final pulumi.Input<String> createdAt,

  /// Account that created the association.
  required final pulumi.Input<String> createdBy,

  /// Custom domain name of the service.
  required final pulumi.Input<String> customDomainName,

  /// List of objects with DNS names.
  required final pulumi.Input<
    List<GetServiceNetworkServiceAssociationsItemDnsEntry>
  >
  dnsEntries,

  /// ID of the association.
  required final pulumi.Input<String> id,

  /// ARN of the associated service.
  required final pulumi.Input<String> serviceArn,

  /// ID of the associated service.
  required final pulumi.Input<String> serviceId,

  /// Name of the associated service.
  required final pulumi.Input<String> serviceName,

  /// ARN of the service network the service is associated with.
  required final pulumi.Input<String> serviceNetworkArn,

  /// ID of the service network the service is associated with.
  required final pulumi.Input<String> serviceNetworkId,

  /// Name of the service network the service is associated with.
  required final pulumi.Input<String> serviceNetworkName,

  /// Status of the association. One of `CREATE_IN_PROGRESS`, `ACTIVE`, `DELETE_IN_PROGRESS`, `CREATE_FAILED`, or `DELETE_FAILED`.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'createdAt': createdAt,
      'createdBy': createdBy,
      'customDomainName': customDomainName,
      'dnsEntries':
          pulumi.Input.mapInputValue<
            List<GetServiceNetworkServiceAssociationsItemDnsEntry>,
            List<Map<String, dynamic>>
          >(
            dnsEntries,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceNetworkServiceAssociationsItemDnsEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'serviceArn': serviceArn,
      'serviceId': serviceId,
      'serviceName': serviceName,
      'serviceNetworkArn': serviceNetworkArn,
      'serviceNetworkId': serviceNetworkId,
      'serviceNetworkName': serviceNetworkName,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      createdBy: pulumi.decodeInput(map['createdBy'], pulumi.decodeString),
      customDomainName: pulumi.decodeInput(
        map['customDomainName'],
        pulumi.decodeString,
      ),
      dnsEntries: pulumi.decodeInput(
        map['dnsEntries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceNetworkServiceAssociationsItemDnsEntry.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      serviceArn: pulumi.decodeInput(map['serviceArn'], pulumi.decodeString),
      serviceId: pulumi.decodeInput(map['serviceId'], pulumi.decodeString),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      serviceNetworkArn: pulumi.decodeInput(
        map['serviceNetworkArn'],
        pulumi.decodeString,
      ),
      serviceNetworkId: pulumi.decodeInput(
        map['serviceNetworkId'],
        pulumi.decodeString,
      ),
      serviceNetworkName: pulumi.decodeInput(
        map['serviceNetworkName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
