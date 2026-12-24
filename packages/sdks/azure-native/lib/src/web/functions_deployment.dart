// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'functions_deployment_storage.dart';

/// Configuration section for the function app deployment.
class const FunctionsDeployment({
  /// Storage for deployed package used by the function app.
  final pulumi.Input<FunctionsDeploymentStorage?>? storage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionsDeploymentStorage,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        FunctionsDeploymentStorage.fromMap,
      ),
    );
  }
}
