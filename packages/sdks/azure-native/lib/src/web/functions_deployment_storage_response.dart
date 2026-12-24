// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'functions_deployment_storage_authentication_response.dart';

/// Storage for deployed package used by the function app.
class const FunctionsDeploymentStorageResponse({
  /// Authentication method to access the storage account for deployment.
  final pulumi.Input<FunctionsDeploymentStorageAuthenticationResponse?>?
  authentication,

  /// Property to select Azure Storage type. Available options: blobContainer.
  final pulumi.Input<String?>? type,

  /// Property to set the URL for the selected Azure Storage type. Example: For blobContainer, the value could be https://&lt;storageAccountName&gt;.blob.core.windows.net/&lt;containerName&gt;.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionsDeploymentStorageAuthenticationResponse,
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
        FunctionsDeploymentStorageAuthenticationResponse.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
