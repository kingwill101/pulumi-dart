// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_directory_workspace_access_property_access_endpoint_config_access_endpoint.dart';

class const GetDirectoryWorkspaceAccessPropertyAccessEndpointConfig({
  /// Set of access endpoints used to control the network paths that users use to access their WorkSpaces.
  required final pulumi.Input<
    List<GetDirectoryWorkspaceAccessPropertyAccessEndpointConfigAccessEndpoint>
  >
  accessEndpoints,

  /// List of protocols that fall back to the public internet when streaming over a VPC endpoint is unavailable.
  required final pulumi.Input<List<String>> internetFallbackProtocols,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessEndpoints':
          pulumi.Input.mapInputValue<
            List<
              GetDirectoryWorkspaceAccessPropertyAccessEndpointConfigAccessEndpoint
            >,
            List<Map<String, dynamic>>
          >(
            accessEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  GetDirectoryWorkspaceAccessPropertyAccessEndpointConfigAccessEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'internetFallbackProtocols': internetFallbackProtocols,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessEndpoints: pulumi.decodeInput(
        map['accessEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDirectoryWorkspaceAccessPropertyAccessEndpointConfigAccessEndpoint
              .fromMap,
        ),
      ),
      internetFallbackProtocols: pulumi.decodeInput(
        map['internetFallbackProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
