// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'functions_deployment_storage_authentication.dart';

/// Storage for deployed package used by the function app.
class const FunctionsDeploymentStorage({
  /// Authentication method to access the storage account for deployment.
  final pulumi.Input<FunctionsDeploymentStorageAuthentication?>? authentication,

  /// Property to select Azure Storage type. Available options: blobContainer.
  final pulumi.Input<dynamic>? type,

  /// Property to set the URL for the selected Azure Storage type. Example: For blobContainer, the value could be https://&lt;storageAccountName&gt;.blob.core.windows.net/&lt;containerName&gt;.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionsDeploymentStorageAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'type': ?type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FunctionsDeploymentStorageAuthentication.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
