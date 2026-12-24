// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PrivateEndpoints proto is used to provide paths for users to send requests privately. To send request via private service access, use predict_http_uri, explain_http_uri or health_http_uri. To send request via private service connect, use service_attachment.
class const GoogleCloudAiplatformV1beta1PrivateEndpointsResponse({
  /// Http(s) path to send explain requests.
  required final pulumi.Input<String> explainHttpUri,

  /// Http(s) path to send health check requests.
  required final pulumi.Input<String> healthHttpUri,

  /// Http(s) path to send prediction requests.
  required final pulumi.Input<String> predictHttpUri,

  /// The name of the service attachment resource. Populated if private service connect is enabled.
  required final pulumi.Input<String> serviceAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'explainHttpUri': explainHttpUri,
      'healthHttpUri': healthHttpUri,
      'predictHttpUri': predictHttpUri,
      'serviceAttachment': serviceAttachment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      explainHttpUri: pulumi.decodeInput(
        map['explainHttpUri'],
        pulumi.decodeString,
      ),
      healthHttpUri: pulumi.decodeInput(
        map['healthHttpUri'],
        pulumi.decodeString,
      ),
      predictHttpUri: pulumi.decodeInput(
        map['predictHttpUri'],
        pulumi.decodeString,
      ),
      serviceAttachment: pulumi.decodeInput(
        map['serviceAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
