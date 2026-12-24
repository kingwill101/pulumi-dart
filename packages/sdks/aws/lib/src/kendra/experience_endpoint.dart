// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExperienceEndpoint({
  /// Endpoint of your Amazon Kendra experience.
  final pulumi.Input<String?>? endpoint,

  /// Type of endpoint for your Amazon Kendra experience.
  final pulumi.Input<String?>? endpointType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': ?endpoint,
      'endpointType': ?endpointType,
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
    );
  }
}
