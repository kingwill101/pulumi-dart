// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_response_gkehub_v1alpha.dart';

/// State for App Dev Exp Feature.
class const AppDevExperienceFeatureStateResponseGkehubV1alpha({
  /// Status of subcomponent that detects configured Service Mesh resources.
  required final pulumi.Input<StatusResponseGkehubV1alpha>
  networkingInstallSucceeded,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkingInstallSucceeded':
          pulumi.Input.mapInputValue<
            StatusResponseGkehubV1alpha,
            Map<String, dynamic>
          >(networkingInstallSucceeded, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkingInstallSucceeded: pulumi.decodeObjectInput(
        map['networkingInstallSucceeded'],
        StatusResponseGkehubV1alpha.fromMap,
      ),
    );
  }
}
