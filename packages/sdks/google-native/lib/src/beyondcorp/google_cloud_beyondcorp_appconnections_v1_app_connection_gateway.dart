// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_beyondcorp_appconnections_v1_app_connection_gateway_type.dart';

/// Gateway represents a user facing component that serves as an entrance to enable connectivity.
class const GoogleCloudBeyondcorpAppconnectionsV1AppConnectionGateway({
  /// AppGateway name in following format: `projects/{project_id}/locations/{location_id}/appgateways/{gateway_id}`
  required final pulumi.Input<String> appGateway,

  /// The type of hosting used by the gateway.
  required final pulumi.Input<
    GoogleCloudBeyondcorpAppconnectionsV1AppConnectionGatewayType
  >
  type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appGateway': appGateway,
      'type':
          pulumi.Input.mapInputValue<
            GoogleCloudBeyondcorpAppconnectionsV1AppConnectionGatewayType,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appGateway: pulumi.decodeInput(map['appGateway'], pulumi.decodeString),
      type: pulumi.decodeEnumInput(
        map['type'],
        GoogleCloudBeyondcorpAppconnectionsV1AppConnectionGatewayType.fromValue,
      ),
    );
  }
}
