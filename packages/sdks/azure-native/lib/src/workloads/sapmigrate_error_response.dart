// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_definition_sap_discovery_site_response.dart';

/// An error response from the SAP migrate resources.
class const SAPMigrateErrorResponse({
  /// Service specific error code which serves as the substatus for the HTTP error code.
  required final pulumi.Input<String> code,

  /// Internal error details.
  required final pulumi.Input<List<ErrorDefinitionSapDiscoverySiteResponse>>
  details,

  /// Description of the error.
  required final pulumi.Input<String> message,

  /// Description of the recommendation.
  required final pulumi.Input<String> recommendation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'details':
          pulumi.Input.mapInputValue<
            List<ErrorDefinitionSapDiscoverySiteResponse>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  ErrorDefinitionSapDiscoverySiteResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'message': message,
      'recommendation': recommendation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      details: pulumi.decodeInput(
        map['details'],
        (value) => pulumi.decodeObjectList(
          value,
          ErrorDefinitionSapDiscoverySiteResponse.fromMap,
        ),
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      recommendation: pulumi.decodeInput(
        map['recommendation'],
        pulumi.decodeString,
      ),
    );
  }
}
