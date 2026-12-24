// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettingsStandardHlsSettingsM3u8Settings({
  /// Number of audio frames to insert for each PES packet.
  final pulumi.Input<int?>? audioFramesPerPes,

  /// Packet identifier (PID) of the elementary audio streams in the transport stream.
  final pulumi.Input<String?>? audioPids,

  /// Packet identifier (PID) for ECM in the transport stream.
  final pulumi.Input<String?>? ecmPid,

  /// When set to `passthrough`, passes through Nielsen ID3.
  final pulumi.Input<String?>? nielsenId3Behavior,

  /// Number of milliseconds between instances of this table in the output transport stream.
  final pulumi.Input<int?>? patInterval,

  /// When set to `pcrEveryPesPacket`, a Program Clock Reference value is inserted for every Packetized Elementary Stream.
  final pulumi.Input<String?>? pcrControl,

  /// Maximum time, in milliseconds, between Program Clock References.
  final pulumi.Input<int?>? pcrPeriod,

  /// Packet identifier (PID) of the Program Clock Reference in the transport stream.
  final pulumi.Input<String?>? pcrPid,

  /// Number of milliseconds between instances of this table in the output transport stream.
  final pulumi.Input<int?>? pmtInterval,

  /// Packet identifier (PID) for the Program Map Table in the transport stream.
  final pulumi.Input<String?>? pmtPid,

  /// Value of the program number field in the Program Map Table.
  final pulumi.Input<int?>? programNum,

  /// When set to `passthrough`, passes through SCTE-35.
  final pulumi.Input<String?>? scte35Behavior,

  /// Packet identifier (PID) of the SCTE-35 stream in the transport stream.
  final pulumi.Input<String?>? scte35Pid,

  /// When set to `passthrough`, passes through timed metadata.
  final pulumi.Input<String?>? timedMetadataBehavior,

  /// Packet identifier (PID) of the timed metadata stream in the transport stream.
  final pulumi.Input<String?>? timedMetadataPid,

  /// Value of the transport stream ID field in the Program Map Table.
  final pulumi.Input<int?>? transportStreamId,

  /// Packet identifier (PID) of the elementary video stream in the transport stream.
  final pulumi.Input<String?>? videoPid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioFramesPerPes': ?audioFramesPerPes,
      'audioPids': ?audioPids,
      'ecmPid': ?ecmPid,
      'nielsenId3Behavior': ?nielsenId3Behavior,
      'patInterval': ?patInterval,
      'pcrControl': ?pcrControl,
      'pcrPeriod': ?pcrPeriod,
      'pcrPid': ?pcrPid,
      'pmtInterval': ?pmtInterval,
      'pmtPid': ?pmtPid,
      'programNum': ?programNum,
      'scte35Behavior': ?scte35Behavior,
      'scte35Pid': ?scte35Pid,
      'timedMetadataBehavior': ?timedMetadataBehavior,
      'timedMetadataPid': ?timedMetadataPid,
      'transportStreamId': ?transportStreamId,
      'videoPid': ?videoPid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioFramesPerPes: pulumi.decodeOptionalInput(
        map['audioFramesPerPes'],
        pulumi.decodeInt,
      ),
      audioPids: pulumi.decodeOptionalInput(
        map['audioPids'],
        pulumi.decodeString,
      ),
      ecmPid: pulumi.decodeOptionalInput(map['ecmPid'], pulumi.decodeString),
      nielsenId3Behavior: pulumi.decodeOptionalInput(
        map['nielsenId3Behavior'],
        pulumi.decodeString,
      ),
      patInterval: pulumi.decodeOptionalInput(
        map['patInterval'],
        pulumi.decodeInt,
      ),
      pcrControl: pulumi.decodeOptionalInput(
        map['pcrControl'],
        pulumi.decodeString,
      ),
      pcrPeriod: pulumi.decodeOptionalInput(map['pcrPeriod'], pulumi.decodeInt),
      pcrPid: pulumi.decodeOptionalInput(map['pcrPid'], pulumi.decodeString),
      pmtInterval: pulumi.decodeOptionalInput(
        map['pmtInterval'],
        pulumi.decodeInt,
      ),
      pmtPid: pulumi.decodeOptionalInput(map['pmtPid'], pulumi.decodeString),
      programNum: pulumi.decodeOptionalInput(
        map['programNum'],
        pulumi.decodeInt,
      ),
      scte35Behavior: pulumi.decodeOptionalInput(
        map['scte35Behavior'],
        pulumi.decodeString,
      ),
      scte35Pid: pulumi.decodeOptionalInput(
        map['scte35Pid'],
        pulumi.decodeString,
      ),
      timedMetadataBehavior: pulumi.decodeOptionalInput(
        map['timedMetadataBehavior'],
        pulumi.decodeString,
      ),
      timedMetadataPid: pulumi.decodeOptionalInput(
        map['timedMetadataPid'],
        pulumi.decodeString,
      ),
      transportStreamId: pulumi.decodeOptionalInput(
        map['transportStreamId'],
        pulumi.decodeInt,
      ),
      videoPid: pulumi.decodeOptionalInput(
        map['videoPid'],
        pulumi.decodeString,
      ),
    );
  }
}
