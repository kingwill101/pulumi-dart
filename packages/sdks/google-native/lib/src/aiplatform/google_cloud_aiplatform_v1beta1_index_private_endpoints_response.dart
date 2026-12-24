// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IndexPrivateEndpoints proto is used to provide paths for users to send requests via private endpoints (e.g. private service access, private service connect). To send request via private service access, use match_grpc_address. To send request via private service connect, use service_attachment.
class const GoogleCloudAiplatformV1beta1IndexPrivateEndpointsResponse({
  /// The ip address used to send match gRPC requests.
  required final pulumi.Input<String> matchGrpcAddress,

  /// The name of the service attachment resource. Populated if private service connect is enabled.
  required final pulumi.Input<String> serviceAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchGrpcAddress': matchGrpcAddress,
      'serviceAttachment': serviceAttachment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchGrpcAddress: pulumi.decodeInput(
        map['matchGrpcAddress'],
        pulumi.decodeString,
      ),
      serviceAttachment: pulumi.decodeInput(
        map['serviceAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
