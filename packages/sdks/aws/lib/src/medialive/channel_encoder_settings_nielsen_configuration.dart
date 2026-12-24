// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsNielsenConfiguration({
  /// Distributor ID assigned to your organization by Nielsen.
  final pulumi.Input<String?>? distributorId,

  /// Enables Nielsen PCM to ID3 tagging.
  final pulumi.Input<String?>? nielsenPcmToId3Tagging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distributorId': ?distributorId,
      'nielsenPcmToId3Tagging': ?nielsenPcmToId3Tagging,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      distributorId: pulumi.decodeOptionalInput(
        map['distributorId'],
        pulumi.decodeString,
      ),
      nielsenPcmToId3Tagging: pulumi.decodeOptionalInput(
        map['nielsenPcmToId3Tagging'],
        pulumi.decodeString,
      ),
    );
  }
}
