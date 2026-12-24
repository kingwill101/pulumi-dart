// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_deployment_parameter_metadata_response.dart';

/// The API deployment parameters metadata.
class const ApiDeploymentParameterMetadataSetResponse({
  /// The package content link parameter.
  final pulumi.Input<ApiDeploymentParameterMetadataResponse?>?
  packageContentLink,

  /// The package content link parameter.
  final pulumi.Input<ApiDeploymentParameterMetadataResponse?>?
  redisCacheConnectionString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'packageContentLink':
          ?pulumi.Input.mapOptionalInputValue<
            ApiDeploymentParameterMetadataResponse,
            Map<String, dynamic>
          >(packageContentLink, (value) => value.toMap()),
      'redisCacheConnectionString':
          ?pulumi.Input.mapOptionalInputValue<
            ApiDeploymentParameterMetadataResponse,
            Map<String, dynamic>
          >(redisCacheConnectionString, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      packageContentLink: pulumi.decodeOptionalObjectInput(
        map['packageContentLink'],
        ApiDeploymentParameterMetadataResponse.fromMap,
      ),
      redisCacheConnectionString: pulumi.decodeOptionalObjectInput(
        map['redisCacheConnectionString'],
        ApiDeploymentParameterMetadataResponse.fromMap,
      ),
    );
  }
}
