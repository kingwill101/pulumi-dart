// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dns_record_response.dart';

/// List of DnsRecord
class const DomainPropertiesVerificationRecordsResponse({
  /// A class that represents a VerificationStatus record.
  final pulumi.Input<DnsRecordResponse?>? dKIM,

  /// A class that represents a VerificationStatus record.
  final pulumi.Input<DnsRecordResponse?>? dKIM2,

  /// A class that represents a VerificationStatus record.
  final pulumi.Input<DnsRecordResponse?>? dMARC,

  /// A class that represents a VerificationStatus record.
  final pulumi.Input<DnsRecordResponse?>? domain,

  /// A class that represents a VerificationStatus record.
  final pulumi.Input<DnsRecordResponse?>? sPF,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dKIM':
          ?pulumi.Input.mapOptionalInputValue<
            DnsRecordResponse,
            Map<String, dynamic>
          >(dKIM, (value) => value.toMap()),
      'dKIM2':
          ?pulumi.Input.mapOptionalInputValue<
            DnsRecordResponse,
            Map<String, dynamic>
          >(dKIM2, (value) => value.toMap()),
      'dMARC':
          ?pulumi.Input.mapOptionalInputValue<
            DnsRecordResponse,
            Map<String, dynamic>
          >(dMARC, (value) => value.toMap()),
      'domain':
          ?pulumi.Input.mapOptionalInputValue<
            DnsRecordResponse,
            Map<String, dynamic>
          >(domain, (value) => value.toMap()),
      'sPF':
          ?pulumi.Input.mapOptionalInputValue<
            DnsRecordResponse,
            Map<String, dynamic>
          >(sPF, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dKIM: pulumi.decodeOptionalObjectInput(
        map['dKIM'],
        DnsRecordResponse.fromMap,
      ),
      dKIM2: pulumi.decodeOptionalObjectInput(
        map['dKIM2'],
        DnsRecordResponse.fromMap,
      ),
      dMARC: pulumi.decodeOptionalObjectInput(
        map['dMARC'],
        DnsRecordResponse.fromMap,
      ),
      domain: pulumi.decodeOptionalObjectInput(
        map['domain'],
        DnsRecordResponse.fromMap,
      ),
      sPF: pulumi.decodeOptionalObjectInput(
        map['sPF'],
        DnsRecordResponse.fromMap,
      ),
    );
  }
}
