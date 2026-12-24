// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'functions_deployment_storage_response.dart';

/// Configuration section for the function app deployment.
class const FunctionsDeploymentResponse({
  /// Storage for deployed package used by the function app.
  final pulumi.Input<FunctionsDeploymentStorageResponse?>? storage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionsDeploymentStorageResponse,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        FunctionsDeploymentStorageResponse.fromMap,
      ),
    );
  }
}
