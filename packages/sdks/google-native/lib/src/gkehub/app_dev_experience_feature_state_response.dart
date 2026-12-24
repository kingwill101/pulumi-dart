// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_response.dart';

/// State for App Dev Exp Feature.
class const AppDevExperienceFeatureStateResponse({
  /// Status of subcomponent that detects configured Service Mesh resources.
  required final pulumi.Input<StatusResponse> networkingInstallSucceeded,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkingInstallSucceeded':
          pulumi.Input.mapInputValue<StatusResponse, Map<String, dynamic>>(
            networkingInstallSucceeded,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkingInstallSucceeded: pulumi.decodeObjectInput(
        map['networkingInstallSucceeded'],
        StatusResponse.fromMap,
      ),
    );
  }
}
