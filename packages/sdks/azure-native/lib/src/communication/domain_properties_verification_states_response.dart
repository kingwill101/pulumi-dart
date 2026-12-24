// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'verification_status_record_response.dart';

/// List of VerificationStatusRecord
class const DomainPropertiesVerificationStatesResponse({
  /// A class that represents a VerificationStatus record.
  final pulumi.Input<VerificationStatusRecordResponse?>? dKIM,

  /// A class that represents a VerificationStatus record.
  final pulumi.Input<VerificationStatusRecordResponse?>? dKIM2,

  /// A class that represents a VerificationStatus record.
  final pulumi.Input<VerificationStatusRecordResponse?>? dMARC,

  /// A class that represents a VerificationStatus record.
  final pulumi.Input<VerificationStatusRecordResponse?>? domain,

  /// A class that represents a VerificationStatus record.
  final pulumi.Input<VerificationStatusRecordResponse?>? sPF,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dKIM':
          ?pulumi.Input.mapOptionalInputValue<
            VerificationStatusRecordResponse,
            Map<String, dynamic>
          >(dKIM, (value) => value.toMap()),
      'dKIM2':
          ?pulumi.Input.mapOptionalInputValue<
            VerificationStatusRecordResponse,
            Map<String, dynamic>
          >(dKIM2, (value) => value.toMap()),
      'dMARC':
          ?pulumi.Input.mapOptionalInputValue<
            VerificationStatusRecordResponse,
            Map<String, dynamic>
          >(dMARC, (value) => value.toMap()),
      'domain':
          ?pulumi.Input.mapOptionalInputValue<
            VerificationStatusRecordResponse,
            Map<String, dynamic>
          >(domain, (value) => value.toMap()),
      'sPF':
          ?pulumi.Input.mapOptionalInputValue<
            VerificationStatusRecordResponse,
            Map<String, dynamic>
          >(sPF, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dKIM: pulumi.decodeOptionalObjectInput(
        map['dKIM'],
        VerificationStatusRecordResponse.fromMap,
      ),
      dKIM2: pulumi.decodeOptionalObjectInput(
        map['dKIM2'],
        VerificationStatusRecordResponse.fromMap,
      ),
      dMARC: pulumi.decodeOptionalObjectInput(
        map['dMARC'],
        VerificationStatusRecordResponse.fromMap,
      ),
      domain: pulumi.decodeOptionalObjectInput(
        map['domain'],
        VerificationStatusRecordResponse.fromMap,
      ),
      sPF: pulumi.decodeOptionalObjectInput(
        map['sPF'],
        VerificationStatusRecordResponse.fromMap,
      ),
    );
  }
}
