// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'time_span_response.dart';

/// An image built by the pipeline.
class const BuiltImageResponse({
  /// Docker Registry 2.0 digest.
  required final pulumi.Input<String> digest,

  /// Name used to push the container image to Google Container Registry, as presented to `docker push`.
  required final pulumi.Input<String> name,

  /// Stores timing information for pushing the specified image.
  required final pulumi.Input<TimeSpanResponse> pushTiming,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'digest': digest,
      'name': name,
      'pushTiming':
          pulumi.Input.mapInputValue<TimeSpanResponse, Map<String, dynamic>>(
            pushTiming,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digest: pulumi.decodeInput(map['digest'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      pushTiming: pulumi.decodeObjectInput(
        map['pushTiming'],
        TimeSpanResponse.fromMap,
      ),
    );
  }
}
