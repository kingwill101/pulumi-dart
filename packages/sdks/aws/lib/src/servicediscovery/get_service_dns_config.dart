// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_dns_config_dns_record.dart';

class const GetServiceDnsConfig({
  /// An array that contains one DnsRecord object for each resource record set. See `dnsRecords` Block for details.
  required final pulumi.Input<List<GetServiceDnsConfigDnsRecord>> dnsRecords,

  /// ID of the namespace that the service belongs to.
  required final pulumi.Input<String> namespaceId,

  /// Routing policy that you want to apply to all records that Route 53 creates when you register an instance and specify the service. Valid Values: MULTIVALUE, WEIGHTED
  required final pulumi.Input<String> routingPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsRecords':
          pulumi.Input.mapInputValue<
            List<GetServiceDnsConfigDnsRecord>,
            List<Map<String, dynamic>>
          >(
            dnsRecords,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceDnsConfigDnsRecord,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'namespaceId': namespaceId,
      'routingPolicy': routingPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsRecords: pulumi.decodeInput(
        map['dnsRecords'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceDnsConfigDnsRecord.fromMap,
        ),
      ),
      namespaceId: pulumi.decodeInput(map['namespaceId'], pulumi.decodeString),
      routingPolicy: pulumi.decodeInput(
        map['routingPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
