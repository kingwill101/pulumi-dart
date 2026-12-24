// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reportable_exception_response.dart';

/// Output of the task that gets TDE certificates in Base64 encoded format.
class const GetTdeCertificatesSqlTaskOutputResponse({
  /// Mapping from certificate name to base 64 encoded format.
  required final pulumi.Input<Map<String, List<String>>>
  base64EncodedCertificates,

  /// Validation errors
  required final pulumi.Input<List<ReportableExceptionResponse>>
  validationErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'base64EncodedCertificates': base64EncodedCertificates,
      'validationErrors':
          pulumi.Input.mapInputValue<
            List<ReportableExceptionResponse>,
            List<Map<String, dynamic>>
          >(
            validationErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ReportableExceptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      base64EncodedCertificates: pulumi.decodeInput(
        map['base64EncodedCertificates'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      validationErrors: pulumi.decodeInput(
        map['validationErrors'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
    );
  }
}
