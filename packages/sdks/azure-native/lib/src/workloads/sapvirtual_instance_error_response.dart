// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_definition_response.dart';

/// An error response from the Virtual Instance for SAP Workload service.
class const SAPVirtualInstanceErrorResponse({
  /// The Virtual Instance for SAP error body.
  final pulumi.Input<ErrorDefinitionResponse?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorDefinitionResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ErrorDefinitionResponse.fromMap,
      ),
    );
  }
}
