// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_dns_config_dns_record.dart';

class const ServiceDnsConfig({
  /// An array that contains one DnsRecord object for each resource record set. See `dnsRecords` Block for details.
  required final pulumi.Input<List<ServiceDnsConfigDnsRecord>> dnsRecords,

  /// The ID of the namespace to use for DNS configuration.
  required final pulumi.Input<String> namespaceId,

  /// The routing policy that you want to apply to all records that Route 53 creates when you register an instance and specify the service. Valid Values: MULTIVALUE, WEIGHTED
  final pulumi.Input<String?>? routingPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsRecords':
          pulumi.Input.mapInputValue<
            List<ServiceDnsConfigDnsRecord>,
            List<Map<String, dynamic>>
          >(
            dnsRecords,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceDnsConfigDnsRecord,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'namespaceId': namespaceId,
      'routingPolicy': ?routingPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsRecords: pulumi.decodeInput(
        map['dnsRecords'],
        (value) =>
            pulumi.decodeObjectList(value, ServiceDnsConfigDnsRecord.fromMap),
      ),
      namespaceId: pulumi.decodeInput(map['namespaceId'], pulumi.decodeString),
      routingPolicy: pulumi.decodeOptionalInput(
        map['routingPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
