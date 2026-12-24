// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_service_reference_response.dart';

/// Log location settings.
class const LogLocationSettingsResponse({
  /// Log storage linked service reference.
  required final pulumi.Input<LinkedServiceReferenceResponse> linkedServiceName,

  /// The path to storage for storing detailed logs of activity execution. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkedServiceName':
          pulumi.Input.mapInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'path': ?path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkedServiceName: pulumi.decodeObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], (value) => value),
    );
  }
}
