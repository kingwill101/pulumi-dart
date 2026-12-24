// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_service_reference_response.dart';

/// Staging settings.
class const StagingSettingsResponse({
  /// Specifies whether to use compression when copying data via an interim staging. Default value is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? enableCompression,

  /// Staging linked service reference.
  required final pulumi.Input<LinkedServiceReferenceResponse> linkedServiceName,

  /// The path to storage for storing the interim data. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableCompression': ?enableCompression,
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
      enableCompression: pulumi.decodeOptionalInput(
        map['enableCompression'],
        (value) => value,
      ),
      linkedServiceName: pulumi.decodeObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], (value) => value),
    );
  }
}
