// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'directory_workspace_access_properties_access_endpoint_config_access_endpoint.dart';

class const DirectoryWorkspaceAccessPropertiesAccessEndpointConfig({
  /// Set of access endpoints used to control the network paths that users use to access their WorkSpaces. Defined below.
  required final pulumi.Input<
    List<DirectoryWorkspaceAccessPropertiesAccessEndpointConfigAccessEndpoint>
  >
  accessEndpoints,

  /// List of protocols that fall back to the public internet when streaming over a VPC endpoint is unavailable. Valid value is `PCOIP`.
  final pulumi.Input<List<String>?>? internetFallbackProtocols,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessEndpoints':
          pulumi.Input.mapInputValue<
            List<
              DirectoryWorkspaceAccessPropertiesAccessEndpointConfigAccessEndpoint
            >,
            List<Map<String, dynamic>>
          >(
            accessEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  DirectoryWorkspaceAccessPropertiesAccessEndpointConfigAccessEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'internetFallbackProtocols': ?internetFallbackProtocols,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessEndpoints: pulumi.decodeInput(
        map['accessEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          DirectoryWorkspaceAccessPropertiesAccessEndpointConfigAccessEndpoint
              .fromMap,
        ),
      ),
      internetFallbackProtocols: pulumi.decodeOptionalInput(
        map['internetFallbackProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
