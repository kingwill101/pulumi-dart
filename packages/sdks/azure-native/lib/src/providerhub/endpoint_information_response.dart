// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointInformationResponse({
  /// The endpoint.
  final pulumi.Input<String?>? endpoint,

  /// The endpoint type.
  final pulumi.Input<String?>? endpointType,

  /// The schema version.
  final pulumi.Input<String?>? schemaVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': ?endpoint,
      'endpointType': ?endpointType,
      'schemaVersion': ?schemaVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeOptionalInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      schemaVersion: pulumi.decodeOptionalInput(
        map['schemaVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
