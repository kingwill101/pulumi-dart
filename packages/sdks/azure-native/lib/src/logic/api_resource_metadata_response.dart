// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_deployment_parameter_metadata_set_response.dart';
import 'wsdl_service_response.dart';

/// The api resource metadata.
class const ApiResourceMetadataResponse({
  /// The api type.
  final pulumi.Input<String?>? apiType,

  /// The brand color.
  final pulumi.Input<String?>? brandColor,

  /// The connection type.
  final pulumi.Input<String?>? connectionType,

  /// The connector deployment parameters metadata.
  final pulumi.Input<ApiDeploymentParameterMetadataSetResponse?>?
  deploymentParameters,

  /// The hide key.
  final pulumi.Input<String?>? hideKey,

  /// The provisioning state.
  final pulumi.Input<String?>? provisioningState,

  /// The source.
  final pulumi.Input<String?>? source,

  /// The tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The WSDL import method.
  final pulumi.Input<String?>? wsdlImportMethod,

  /// The WSDL service.
  final pulumi.Input<WsdlServiceResponse?>? wsdlService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiType': ?apiType,
      'brandColor': ?brandColor,
      'connectionType': ?connectionType,
      'deploymentParameters':
          ?pulumi.Input.mapOptionalInputValue<
            ApiDeploymentParameterMetadataSetResponse,
            Map<String, dynamic>
          >(deploymentParameters, (value) => value.toMap()),
      'hideKey': ?hideKey,
      'provisioningState': ?provisioningState,
      'source': ?source,
      'tags': ?tags,
      'wsdlImportMethod': ?wsdlImportMethod,
      'wsdlService':
          ?pulumi.Input.mapOptionalInputValue<
            WsdlServiceResponse,
            Map<String, dynamic>
          >(wsdlService, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiType: pulumi.decodeOptionalInput(map['apiType'], pulumi.decodeString),
      brandColor: pulumi.decodeOptionalInput(
        map['brandColor'],
        pulumi.decodeString,
      ),
      connectionType: pulumi.decodeOptionalInput(
        map['connectionType'],
        pulumi.decodeString,
      ),
      deploymentParameters: pulumi.decodeOptionalObjectInput(
        map['deploymentParameters'],
        ApiDeploymentParameterMetadataSetResponse.fromMap,
      ),
      hideKey: pulumi.decodeOptionalInput(map['hideKey'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      wsdlImportMethod: pulumi.decodeOptionalInput(
        map['wsdlImportMethod'],
        pulumi.decodeString,
      ),
      wsdlService: pulumi.decodeOptionalObjectInput(
        map['wsdlService'],
        WsdlServiceResponse.fromMap,
      ),
    );
  }
}
