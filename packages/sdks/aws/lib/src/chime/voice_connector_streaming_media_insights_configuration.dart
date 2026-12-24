// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VoiceConnectorStreamingMediaInsightsConfiguration({
  /// The media insights configuration that will be invoked by the Voice Connector.
  final pulumi.Input<String?>? configurationArn,

  /// When `true`, the media insights configuration is not enabled. Defaults to `false`.
  final pulumi.Input<bool?>? disabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationArn': ?configurationArn,
      'disabled': ?disabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationArn: pulumi.decodeOptionalInput(
        map['configurationArn'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
    );
  }
}
