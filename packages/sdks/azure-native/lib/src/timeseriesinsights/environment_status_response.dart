// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingress_environment_status_response.dart';
import 'warm_storage_environment_status_response.dart';

/// An object that represents the status of the environment, and its internal state in the Time Series Insights service.
class const EnvironmentStatusResponse({
  /// An object that represents the status of ingress on an environment.
  required final pulumi.Input<IngressEnvironmentStatusResponse> ingress,

  /// An object that represents the status of warm storage on an environment.
  required final pulumi.Input<WarmStorageEnvironmentStatusResponse> warmStorage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingress':
          pulumi.Input.mapInputValue<
            IngressEnvironmentStatusResponse,
            Map<String, dynamic>
          >(ingress, (value) => value.toMap()),
      'warmStorage':
          pulumi.Input.mapInputValue<
            WarmStorageEnvironmentStatusResponse,
            Map<String, dynamic>
          >(warmStorage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingress: pulumi.decodeObjectInput(
        map['ingress'],
        IngressEnvironmentStatusResponse.fromMap,
      ),
      warmStorage: pulumi.decodeObjectInput(
        map['warmStorage'],
        WarmStorageEnvironmentStatusResponse.fromMap,
      ),
    );
  }
}
