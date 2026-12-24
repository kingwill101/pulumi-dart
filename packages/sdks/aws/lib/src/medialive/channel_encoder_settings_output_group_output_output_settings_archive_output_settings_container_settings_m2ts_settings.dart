// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_output_settings_archive_output_settings_container_settings_m2ts_settings_dvb_nit_settings.dart';
import 'channel_encoder_settings_output_group_output_output_settings_archive_output_settings_container_settings_m2ts_settings_dvb_sdt_settings.dart';
import 'channel_encoder_settings_output_group_output_output_settings_archive_output_settings_container_settings_m2ts_settings_dvb_tdt_settings.dart';

class const ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettingsM2tsSettings({
  /// When set to `drop`, output audio streams are removed from the program if the selected input audio stream is removed from the input.
  final pulumi.Input<String?>? absentInputAudioBehavior,

  /// When set to `enabled`, uses ARIB-compliant captioning.
  final pulumi.Input<String?>? arib,

  /// Packet identifier (PID) for ARIB captions in the transport stream.
  final pulumi.Input<String?>? aribCaptionsPid,

  /// How to pass along the ARIB captions.
  final pulumi.Input<String?>? aribCaptionsPidControl,

  /// When set to `dvb`, uses DVB buffer model for Dolby Digital audio.
  final pulumi.Input<String?>? audioBufferModel,

  /// Number of audio frames to insert for each PES packet.
  final pulumi.Input<int?>? audioFramesPerPes,

  /// Packet identifier (PID) of the elementary audio streams in the transport stream.
  final pulumi.Input<String?>? audioPids,

  /// When set to `atsc`, uses stream type `0x81` for AC3 and stream type `0x87` for EAC3.
  final pulumi.Input<String?>? audioStreamType,

  /// Output bitrate, in bits per second, of the transport stream.
  final pulumi.Input<int?>? bitrate,

  /// Controls the timing accuracy for output network traffic.
  final pulumi.Input<String?>? bufferModel,

  /// When set to `enabled`, generates a captions service descriptor in the PMT.
  final pulumi.Input<String?>? ccDescriptor,

  /// DVB Network Information Table (NIT) settings. See `dvbNitSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettingsM2tsSettingsDvbNitSettings?
  >?
  dvbNitSettings,

  /// DVB Service Description Table (SDT) settings. See `dvbSdtSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettingsM2tsSettingsDvbSdtSettings?
  >?
  dvbSdtSettings,

  /// Packet identifier (PID) for input source DVB Subtitle data to this output.
  final pulumi.Input<String?>? dvbSubPids,

  /// DVB Time and Date Table (TDT) settings. See `dvbTdtSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettingsM2tsSettingsDvbTdtSettings?
  >?
  dvbTdtSettings,

  /// Packet identifier (PID) for input source DVB Teletext data to this output.
  final pulumi.Input<String?>? dvbTeletextPid,

  /// When set to `passthrough`, passes through EBIF messages from the input source to this output.
  final pulumi.Input<String?>? ebif,

  /// When set to `videoAndFixedIntervals`, adds Encoder Boundary Points for each elementary audio stream.
  final pulumi.Input<String?>? ebpAudioInterval,

  /// Amount of time, in milliseconds, that the encoder looks ahead for Encoder Boundary Points.
  final pulumi.Input<int?>? ebpLookaheadMs,

  /// Controls placement of Encoder Boundary Points on the video PID and audio PIDs.
  final pulumi.Input<String?>? ebpPlacement,

  /// Packet identifier (PID) for ECM in the transport stream.
  final pulumi.Input<String?>? ecmPid,

  /// When set to `include`, writes the stream to the PES header.
  final pulumi.Input<String?>? esRateInPes,

  /// Packet identifier (PID) for input source ETV Platform data to this output.
  final pulumi.Input<String?>? etvPlatformPid,

  /// Packet identifier (PID) for input source ETV Signal data to this output.
  final pulumi.Input<String?>? etvSignalPid,

  /// Length, in seconds, of each fragment, used only with EBP markers.
  final pulumi.Input<double?>? fragmentTime,

  /// When set to `passthrough`, passes through KLV data from the SCTE-35 source.
  final pulumi.Input<String?>? klv,

  /// Packet identifier (PID) for input source KLV data to this output.
  final pulumi.Input<String?>? klvDataPids,

  /// When set to `passthrough`, passes through Nielsen ID3.
  final pulumi.Input<String?>? nielsenId3Behavior,

  /// Value, in bits per second, to insert null packets into the transport stream.
  final pulumi.Input<double?>? nullPacketBitrate,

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

  /// When set to `vbr`, does not insert null packets into the transport stream.
  final pulumi.Input<String?>? rateMode,

  /// Packet identifier (PID) for input source SCTE-27 data to this output.
  final pulumi.Input<String?>? scte27Pids,

  /// When set to `passthrough`, passes any SCTE-35 signals from the input source to this output.
  final pulumi.Input<String?>? scte35Control,

  /// Packet identifier (PID) of the SCTE-35 stream in the transport stream.
  final pulumi.Input<String?>? scte35Pid,

  /// Type of segmentation markers to include.
  final pulumi.Input<String?>? segmentationMarkers,

  /// Whether segmentation markers are included at the start of a stream.
  final pulumi.Input<String?>? segmentationStyle,

  /// Length, in seconds, of each segment.
  final pulumi.Input<double?>? segmentationTime,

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
      'absentInputAudioBehavior': ?absentInputAudioBehavior,
      'arib': ?arib,
      'aribCaptionsPid': ?aribCaptionsPid,
      'aribCaptionsPidControl': ?aribCaptionsPidControl,
      'audioBufferModel': ?audioBufferModel,
      'audioFramesPerPes': ?audioFramesPerPes,
      'audioPids': ?audioPids,
      'audioStreamType': ?audioStreamType,
      'bitrate': ?bitrate,
      'bufferModel': ?bufferModel,
      'ccDescriptor': ?ccDescriptor,
      'dvbNitSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettingsM2tsSettingsDvbNitSettings,
            Map<String, dynamic>
          >(dvbNitSettings, (value) => value.toMap()),
      'dvbSdtSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettingsM2tsSettingsDvbSdtSettings,
            Map<String, dynamic>
          >(dvbSdtSettings, (value) => value.toMap()),
      'dvbSubPids': ?dvbSubPids,
      'dvbTdtSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettingsM2tsSettingsDvbTdtSettings,
            Map<String, dynamic>
          >(dvbTdtSettings, (value) => value.toMap()),
      'dvbTeletextPid': ?dvbTeletextPid,
      'ebif': ?ebif,
      'ebpAudioInterval': ?ebpAudioInterval,
      'ebpLookaheadMs': ?ebpLookaheadMs,
      'ebpPlacement': ?ebpPlacement,
      'ecmPid': ?ecmPid,
      'esRateInPes': ?esRateInPes,
      'etvPlatformPid': ?etvPlatformPid,
      'etvSignalPid': ?etvSignalPid,
      'fragmentTime': ?fragmentTime,
      'klv': ?klv,
      'klvDataPids': ?klvDataPids,
      'nielsenId3Behavior': ?nielsenId3Behavior,
      'nullPacketBitrate': ?nullPacketBitrate,
      'patInterval': ?patInterval,
      'pcrControl': ?pcrControl,
      'pcrPeriod': ?pcrPeriod,
      'pcrPid': ?pcrPid,
      'pmtInterval': ?pmtInterval,
      'pmtPid': ?pmtPid,
      'programNum': ?programNum,
      'rateMode': ?rateMode,
      'scte27Pids': ?scte27Pids,
      'scte35Control': ?scte35Control,
      'scte35Pid': ?scte35Pid,
      'segmentationMarkers': ?segmentationMarkers,
      'segmentationStyle': ?segmentationStyle,
      'segmentationTime': ?segmentationTime,
      'timedMetadataBehavior': ?timedMetadataBehavior,
      'timedMetadataPid': ?timedMetadataPid,
      'transportStreamId': ?transportStreamId,
      'videoPid': ?videoPid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      absentInputAudioBehavior: pulumi.decodeOptionalInput(
        map['absentInputAudioBehavior'],
        pulumi.decodeString,
      ),
      arib: pulumi.decodeOptionalInput(map['arib'], pulumi.decodeString),
      aribCaptionsPid: pulumi.decodeOptionalInput(
        map['aribCaptionsPid'],
        pulumi.decodeString,
      ),
      aribCaptionsPidControl: pulumi.decodeOptionalInput(
        map['aribCaptionsPidControl'],
        pulumi.decodeString,
      ),
      audioBufferModel: pulumi.decodeOptionalInput(
        map['audioBufferModel'],
        pulumi.decodeString,
      ),
      audioFramesPerPes: pulumi.decodeOptionalInput(
        map['audioFramesPerPes'],
        pulumi.decodeInt,
      ),
      audioPids: pulumi.decodeOptionalInput(
        map['audioPids'],
        pulumi.decodeString,
      ),
      audioStreamType: pulumi.decodeOptionalInput(
        map['audioStreamType'],
        pulumi.decodeString,
      ),
      bitrate: pulumi.decodeOptionalInput(map['bitrate'], pulumi.decodeInt),
      bufferModel: pulumi.decodeOptionalInput(
        map['bufferModel'],
        pulumi.decodeString,
      ),
      ccDescriptor: pulumi.decodeOptionalInput(
        map['ccDescriptor'],
        pulumi.decodeString,
      ),
      dvbNitSettings: pulumi.decodeOptionalObjectInput(
        map['dvbNitSettings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettingsM2tsSettingsDvbNitSettings
            .fromMap,
      ),
      dvbSdtSettings: pulumi.decodeOptionalObjectInput(
        map['dvbSdtSettings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettingsM2tsSettingsDvbSdtSettings
            .fromMap,
      ),
      dvbSubPids: pulumi.decodeOptionalInput(
        map['dvbSubPids'],
        pulumi.decodeString,
      ),
      dvbTdtSettings: pulumi.decodeOptionalObjectInput(
        map['dvbTdtSettings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettingsM2tsSettingsDvbTdtSettings
            .fromMap,
      ),
      dvbTeletextPid: pulumi.decodeOptionalInput(
        map['dvbTeletextPid'],
        pulumi.decodeString,
      ),
      ebif: pulumi.decodeOptionalInput(map['ebif'], pulumi.decodeString),
      ebpAudioInterval: pulumi.decodeOptionalInput(
        map['ebpAudioInterval'],
        pulumi.decodeString,
      ),
      ebpLookaheadMs: pulumi.decodeOptionalInput(
        map['ebpLookaheadMs'],
        pulumi.decodeInt,
      ),
      ebpPlacement: pulumi.decodeOptionalInput(
        map['ebpPlacement'],
        pulumi.decodeString,
      ),
      ecmPid: pulumi.decodeOptionalInput(map['ecmPid'], pulumi.decodeString),
      esRateInPes: pulumi.decodeOptionalInput(
        map['esRateInPes'],
        pulumi.decodeString,
      ),
      etvPlatformPid: pulumi.decodeOptionalInput(
        map['etvPlatformPid'],
        pulumi.decodeString,
      ),
      etvSignalPid: pulumi.decodeOptionalInput(
        map['etvSignalPid'],
        pulumi.decodeString,
      ),
      fragmentTime: pulumi.decodeOptionalInput(
        map['fragmentTime'],
        pulumi.decodeNumber,
      ),
      klv: pulumi.decodeOptionalInput(map['klv'], pulumi.decodeString),
      klvDataPids: pulumi.decodeOptionalInput(
        map['klvDataPids'],
        pulumi.decodeString,
      ),
      nielsenId3Behavior: pulumi.decodeOptionalInput(
        map['nielsenId3Behavior'],
        pulumi.decodeString,
      ),
      nullPacketBitrate: pulumi.decodeOptionalInput(
        map['nullPacketBitrate'],
        pulumi.decodeNumber,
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
      rateMode: pulumi.decodeOptionalInput(
        map['rateMode'],
        pulumi.decodeString,
      ),
      scte27Pids: pulumi.decodeOptionalInput(
        map['scte27Pids'],
        pulumi.decodeString,
      ),
      scte35Control: pulumi.decodeOptionalInput(
        map['scte35Control'],
        pulumi.decodeString,
      ),
      scte35Pid: pulumi.decodeOptionalInput(
        map['scte35Pid'],
        pulumi.decodeString,
      ),
      segmentationMarkers: pulumi.decodeOptionalInput(
        map['segmentationMarkers'],
        pulumi.decodeString,
      ),
      segmentationStyle: pulumi.decodeOptionalInput(
        map['segmentationStyle'],
        pulumi.decodeString,
      ),
      segmentationTime: pulumi.decodeOptionalInput(
        map['segmentationTime'],
        pulumi.decodeNumber,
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
