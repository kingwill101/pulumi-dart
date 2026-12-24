// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dns_record_response.dart';
import 'status_response.dart';

/// A set of DNS records relevant to the setup and maintenance of a custom domain in Firebase Hosting.
class const DnsRecordSetResponse({
  /// An error Hosting services encountered when querying your domain name's DNS records. Note: Hosting ignores `NXDOMAIN` errors, as those generally just mean that a domain name hasn't been set up yet.
  required final pulumi.Input<StatusResponse> checkError,

  /// The domain name the record set pertains to.
  required final pulumi.Input<String> domainName,

  /// Records on the domain.
  required final pulumi.Input<List<DnsRecordResponse>> records,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkError':
          pulumi.Input.mapInputValue<StatusResponse, Map<String, dynamic>>(
            checkError,
            (value) => value.toMap(),
          ),
      'domainName': domainName,
      'records':
          pulumi.Input.mapInputValue<
            List<DnsRecordResponse>,
            List<Map<String, dynamic>>
          >(
            records,
            (value) =>
                pulumi.Input.encodeList<
                  DnsRecordResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkError: pulumi.decodeObjectInput(
        map['checkError'],
        StatusResponse.fromMap,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      records: pulumi.decodeInput(
        map['records'],
        (value) => pulumi.decodeObjectList(value, DnsRecordResponse.fromMap),
      ),
    );
  }
}
