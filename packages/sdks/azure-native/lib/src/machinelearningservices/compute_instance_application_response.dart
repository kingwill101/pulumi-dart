// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines an Aml Instance application and its connectivity endpoint URI.
class const ComputeInstanceApplicationResponse({
  /// Name of the ComputeInstance application.
  final pulumi.Input<String?>? displayName,

  /// Application' endpoint URI.
  final pulumi.Input<String?>? endpointUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'endpointUri': ?endpointUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      endpointUri: pulumi.decodeOptionalInput(
        map['endpointUri'],
        pulumi.decodeString,
      ),
    );
  }
}
