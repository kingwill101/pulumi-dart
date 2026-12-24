// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dns_resource_reference_response.dart';

/// Result data returned by getDnsResourceReferenceByTarResources.
class const GetDnsResourceReferenceByTarResourcesResult({
  /// The result of dns resource reference request. A list of dns resource references for each of the azure resource in the request
  final List<DnsResourceReferenceResponse>? dnsResourceReferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsResourceReferences': ?switch (dnsResourceReferences) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DnsResourceReferenceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsResourceReferences: pulumi.decodeOptional(
        map['dnsResourceReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          DnsResourceReferenceResponse.fromMap,
        ),
      ),
    );
  }
}
