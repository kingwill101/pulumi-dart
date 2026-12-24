// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dns_record_set_response.dart';

/// A set of DNS record updates that you should make to allow Hosting to serve secure content in response to requests against your domain name. These updates present the current state of your domain name's DNS records when Hosting last queried them, and the desired set of records that Hosting needs to see before your custom domain can be fully active.
class const DnsUpdatesResponse({
  /// The last time Hosting checked your custom domain's DNS records.
  required final pulumi.Input<String> checkTime,

  /// The set of DNS records Hosting needs to serve secure content on the domain.
  required final pulumi.Input<List<DnsRecordSetResponse>> desired,

  /// The set of DNS records Hosting discovered when inspecting a domain.
  required final pulumi.Input<List<DnsRecordSetResponse>> discovered,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkTime': checkTime,
      'desired':
          pulumi.Input.mapInputValue<
            List<DnsRecordSetResponse>,
            List<Map<String, dynamic>>
          >(
            desired,
            (value) =>
                pulumi.Input.encodeList<
                  DnsRecordSetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'discovered':
          pulumi.Input.mapInputValue<
            List<DnsRecordSetResponse>,
            List<Map<String, dynamic>>
          >(
            discovered,
            (value) =>
                pulumi.Input.encodeList<
                  DnsRecordSetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkTime: pulumi.decodeInput(map['checkTime'], pulumi.decodeString),
      desired: pulumi.decodeInput(
        map['desired'],
        (value) => pulumi.decodeObjectList(value, DnsRecordSetResponse.fromMap),
      ),
      discovered: pulumi.decodeInput(
        map['discovered'],
        (value) => pulumi.decodeObjectList(value, DnsRecordSetResponse.fromMap),
      ),
    );
  }
}
