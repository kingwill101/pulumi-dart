// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiEndpointDeployedModelPrivateEndpoint({
  /// (Output)
  /// Output only. Http(s) path to send explain requests.
  final pulumi.Input<String?>? explainHttpUri,

  /// (Output)
  /// Output only. Http(s) path to send health check requests.
  final pulumi.Input<String?>? healthHttpUri,

  /// (Output)
  /// Output only. Http(s) path to send prediction requests.
  final pulumi.Input<String?>? predictHttpUri,

  /// (Output)
  /// Output only. The name of the service attachment resource. Populated if private service connect is enabled.
  final pulumi.Input<String?>? serviceAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'explainHttpUri': ?explainHttpUri,
      'healthHttpUri': ?healthHttpUri,
      'predictHttpUri': ?predictHttpUri,
      'serviceAttachment': ?serviceAttachment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      explainHttpUri: pulumi.decodeOptionalInput(
        map['explainHttpUri'],
        pulumi.decodeString,
      ),
      healthHttpUri: pulumi.decodeOptionalInput(
        map['healthHttpUri'],
        pulumi.decodeString,
      ),
      predictHttpUri: pulumi.decodeOptionalInput(
        map['predictHttpUri'],
        pulumi.decodeString,
      ),
      serviceAttachment: pulumi.decodeOptionalInput(
        map['serviceAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
