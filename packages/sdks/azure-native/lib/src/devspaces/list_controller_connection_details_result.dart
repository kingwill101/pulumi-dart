// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'controller_connection_details_response.dart';

/// Result data returned by listControllerConnectionDetails.
class const ListControllerConnectionDetailsResult({
  /// List of Azure Dev Spaces Controller connection details.
  final List<ControllerConnectionDetailsResponse>? connectionDetailsList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionDetailsList': ?switch (connectionDetailsList) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ControllerConnectionDetailsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionDetailsList: pulumi.decodeOptional(
        map['connectionDetailsList'],
        (value) => pulumi.decodeObjectList(
          value,
          ControllerConnectionDetailsResponse.fromMap,
        ),
      ),
    );
  }
}
