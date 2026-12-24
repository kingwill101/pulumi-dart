// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'voice_connector_group_connector.dart';

/// {@template pulumi_chime_voice_connector_group_voice_connector_group_args_doc}
/// The set of arguments for VoiceConnectorGroup.
/// {@endtemplate}
/// {@macro pulumi_chime_voice_connector_group_voice_connector_group_args_doc}
class const VoiceConnectorGroupArgs({
  /// The Amazon Chime Voice Connectors to route inbound calls to.
  final pulumi.Input<List<VoiceConnectorGroupConnector>?>? connectors,

  /// The name of the Amazon Chime Voice Connector group.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<VoiceConnectorGroupConnector>,
            List<Map<String, dynamic>>
          >(
            connectors,
            (value) =>
                pulumi.Input.encodeList<
                  VoiceConnectorGroupConnector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectors: pulumi.decodeOptionalInput(
        map['connectors'],
        (value) => pulumi.decodeObjectList(
          value,
          VoiceConnectorGroupConnector.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
