// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_group_settings_hls_group_settings_caption_language_mapping.dart';
import 'channel_encoder_settings_output_group_output_group_settings_hls_group_settings_destination.dart';
import 'channel_encoder_settings_output_group_output_group_settings_hls_group_settings_hls_cdn_setting.dart';
import 'channel_encoder_settings_output_group_output_group_settings_hls_group_settings_key_provider_settings.dart';

class const ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettings({
  /// List of markers used to insert ad avail markers in the HLS output.
  final pulumi.Input<List<String>?>? adMarkers,

  /// Prepends a value to the URI of each media (segment) file in the manifest.
  final pulumi.Input<String?>? baseUrlContent,

  /// Alternate base URL for content, used for redundant manifest configurations.
  final pulumi.Input<String?>? baseUrlContent1,

  /// Prepends a value to the URI of each variant manifest file in the master manifest.
  final pulumi.Input<String?>? baseUrlManifest,

  /// Alternate base URL for manifests, used for redundant manifest configurations.
  final pulumi.Input<String?>? baseUrlManifest1,

  /// Mapping of up to 4 caption channels to caption languages. See `captionLanguageMappings` Block for details.
  final pulumi.Input<
    List<
      ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsCaptionLanguageMapping
    >?
  >?
  captionLanguageMappings,

  /// How audio and caption language setting tags are written in the manifest.
  final pulumi.Input<String?>? captionLanguageSetting,

  /// When set to `disabled`, sets the `#EXT-X-ALLOW-CACHE:no` tag in the manifest.
  final pulumi.Input<String?>? clientCache,

  /// Specification to use for the codec in the manifest.
  final pulumi.Input<String?>? codecSpecification,

  /// 128-bit, 16-byte hex value represented by a 32-character text string, used with the key for encrypting blocks.
  final pulumi.Input<String?>? constantIv,

  /// Place where the segments and manifests are written. See `destination` Block for details.
  required final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsDestination
  >
  destination,

  /// Place for the media and manifest files.
  final pulumi.Input<String?>? directoryStructure,

  /// How the `EXT-X-DISCONTINUITY` tags are inserted.
  final pulumi.Input<String?>? discontinuityTags,

  /// Encryption type.
  final pulumi.Input<String?>? encryptionType,

  /// Parameters that control the interactions with the CDN. See `hlsCdnSettings` Block for details.
  final pulumi.Input<
    List<
      ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSetting
    >?
  >?
  hlsCdnSettings,

  /// State of HLS ID3 segment tagging.
  final pulumi.Input<String?>? hlsId3SegmentTagging,

  /// When set to `standard`, an I-Frame only playlist is written out for each video output in the output group.
  final pulumi.Input<String?>? iframeOnlyPlaylists,

  /// Behavior of the segment that is in progress at a channel restart or input switch.
  final pulumi.Input<String?>? incompleteSegmentBehavior,

  /// Number of segments to keep in the manifest.
  final pulumi.Input<int?>? indexNSegments,

  /// Parameter that controls output group behavior on an input loss.
  final pulumi.Input<String?>? inputLossAction,

  /// Whether the initialization vector is included in the key method on the segment.
  final pulumi.Input<String?>? ivInManifest,

  /// Whether the initialization vector follows the segment number or is from the group.
  final pulumi.Input<String?>? ivSource,

  /// Number of segments to retain in the destination directory.
  final pulumi.Input<int?>? keepSegments,

  /// Value for the key URI format in the key method.
  final pulumi.Input<String?>? keyFormat,

  /// Versions of the key format in the key method.
  final pulumi.Input<String?>? keyFormatVersions,

  /// Key provider settings. See `keyProviderSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsKeyProviderSettings?
  >?
  keyProviderSettings,

  /// Whether the manifest is compressed with gzip.
  final pulumi.Input<String?>? manifestCompression,

  /// Format of the segment duration in the manifest.
  final pulumi.Input<String?>? manifestDurationFormat,

  /// Minimum length, in seconds, for each segment.
  final pulumi.Input<int?>? minSegmentLength,

  /// HLS mode.
  final pulumi.Input<String?>? mode,

  /// Generation of the manifest and segments or only variant manifests.
  final pulumi.Input<String?>? outputSelection,

  /// Whether to include an `EXT-X-PROGRAM-DATE-TIME` tag.
  final pulumi.Input<String?>? programDateTime,

  /// Clock source for the `EXT-X-PROGRAM-DATE-TIME` tag.
  final pulumi.Input<String?>? programDateTimeClock,

  /// Period, in seconds, between `EXT-X-PROGRAM-DATE-TIME` tags.
  final pulumi.Input<int?>? programDateTimePeriod,

  /// When set to `enabled`, writes a secondary manifest for each output group.
  final pulumi.Input<String?>? redundantManifest,

  /// Length, in seconds, of each segment.
  final pulumi.Input<int?>? segmentLength,

  /// Number of segments to write to a subdirectory before starting a new one.
  final pulumi.Input<int?>? segmentsPerSubdirectory,

  /// Whether to include the resolution in the `EXT-X-STREAM-INF` tag.
  final pulumi.Input<String?>? streamInfResolution,

  /// ID3 frame used for timed metadata.
  final pulumi.Input<String?>? timedMetadataId3Frame,

  /// Period, in seconds, between ID3 frames for timed metadata.
  final pulumi.Input<int?>? timedMetadataId3Period,

  /// Value, in milliseconds, to offset the program date time from the input timestamp.
  final pulumi.Input<int?>? timestampDeltaMilliseconds,

  /// Whether segments are placed in subdirectories.
  final pulumi.Input<String?>? tsFileMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adMarkers': ?adMarkers,
      'baseUrlContent': ?baseUrlContent,
      'baseUrlContent1': ?baseUrlContent1,
      'baseUrlManifest': ?baseUrlManifest,
      'baseUrlManifest1': ?baseUrlManifest1,
      'captionLanguageMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsCaptionLanguageMapping
            >,
            List<Map<String, dynamic>>
          >(
            captionLanguageMappings,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsCaptionLanguageMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'captionLanguageSetting': ?captionLanguageSetting,
      'clientCache': ?clientCache,
      'codecSpecification': ?codecSpecification,
      'constantIv': ?constantIv,
      'destination':
          pulumi.Input.mapInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'directoryStructure': ?directoryStructure,
      'discontinuityTags': ?discontinuityTags,
      'encryptionType': ?encryptionType,
      'hlsCdnSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSetting
            >,
            List<Map<String, dynamic>>
          >(
            hlsCdnSettings,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hlsId3SegmentTagging': ?hlsId3SegmentTagging,
      'iframeOnlyPlaylists': ?iframeOnlyPlaylists,
      'incompleteSegmentBehavior': ?incompleteSegmentBehavior,
      'indexNSegments': ?indexNSegments,
      'inputLossAction': ?inputLossAction,
      'ivInManifest': ?ivInManifest,
      'ivSource': ?ivSource,
      'keepSegments': ?keepSegments,
      'keyFormat': ?keyFormat,
      'keyFormatVersions': ?keyFormatVersions,
      'keyProviderSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsKeyProviderSettings,
            Map<String, dynamic>
          >(keyProviderSettings, (value) => value.toMap()),
      'manifestCompression': ?manifestCompression,
      'manifestDurationFormat': ?manifestDurationFormat,
      'minSegmentLength': ?minSegmentLength,
      'mode': ?mode,
      'outputSelection': ?outputSelection,
      'programDateTime': ?programDateTime,
      'programDateTimeClock': ?programDateTimeClock,
      'programDateTimePeriod': ?programDateTimePeriod,
      'redundantManifest': ?redundantManifest,
      'segmentLength': ?segmentLength,
      'segmentsPerSubdirectory': ?segmentsPerSubdirectory,
      'streamInfResolution': ?streamInfResolution,
      'timedMetadataId3Frame': ?timedMetadataId3Frame,
      'timedMetadataId3Period': ?timedMetadataId3Period,
      'timestampDeltaMilliseconds': ?timestampDeltaMilliseconds,
      'tsFileMode': ?tsFileMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adMarkers: pulumi.decodeOptionalInput(
        map['adMarkers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      baseUrlContent: pulumi.decodeOptionalInput(
        map['baseUrlContent'],
        pulumi.decodeString,
      ),
      baseUrlContent1: pulumi.decodeOptionalInput(
        map['baseUrlContent1'],
        pulumi.decodeString,
      ),
      baseUrlManifest: pulumi.decodeOptionalInput(
        map['baseUrlManifest'],
        pulumi.decodeString,
      ),
      baseUrlManifest1: pulumi.decodeOptionalInput(
        map['baseUrlManifest1'],
        pulumi.decodeString,
      ),
      captionLanguageMappings: pulumi.decodeOptionalInput(
        map['captionLanguageMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsCaptionLanguageMapping
              .fromMap,
        ),
      ),
      captionLanguageSetting: pulumi.decodeOptionalInput(
        map['captionLanguageSetting'],
        pulumi.decodeString,
      ),
      clientCache: pulumi.decodeOptionalInput(
        map['clientCache'],
        pulumi.decodeString,
      ),
      codecSpecification: pulumi.decodeOptionalInput(
        map['codecSpecification'],
        pulumi.decodeString,
      ),
      constantIv: pulumi.decodeOptionalInput(
        map['constantIv'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeObjectInput(
        map['destination'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsDestination
            .fromMap,
      ),
      directoryStructure: pulumi.decodeOptionalInput(
        map['directoryStructure'],
        pulumi.decodeString,
      ),
      discontinuityTags: pulumi.decodeOptionalInput(
        map['discontinuityTags'],
        pulumi.decodeString,
      ),
      encryptionType: pulumi.decodeOptionalInput(
        map['encryptionType'],
        pulumi.decodeString,
      ),
      hlsCdnSettings: pulumi.decodeOptionalInput(
        map['hlsCdnSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsHlsCdnSetting
              .fromMap,
        ),
      ),
      hlsId3SegmentTagging: pulumi.decodeOptionalInput(
        map['hlsId3SegmentTagging'],
        pulumi.decodeString,
      ),
      iframeOnlyPlaylists: pulumi.decodeOptionalInput(
        map['iframeOnlyPlaylists'],
        pulumi.decodeString,
      ),
      incompleteSegmentBehavior: pulumi.decodeOptionalInput(
        map['incompleteSegmentBehavior'],
        pulumi.decodeString,
      ),
      indexNSegments: pulumi.decodeOptionalInput(
        map['indexNSegments'],
        pulumi.decodeInt,
      ),
      inputLossAction: pulumi.decodeOptionalInput(
        map['inputLossAction'],
        pulumi.decodeString,
      ),
      ivInManifest: pulumi.decodeOptionalInput(
        map['ivInManifest'],
        pulumi.decodeString,
      ),
      ivSource: pulumi.decodeOptionalInput(
        map['ivSource'],
        pulumi.decodeString,
      ),
      keepSegments: pulumi.decodeOptionalInput(
        map['keepSegments'],
        pulumi.decodeInt,
      ),
      keyFormat: pulumi.decodeOptionalInput(
        map['keyFormat'],
        pulumi.decodeString,
      ),
      keyFormatVersions: pulumi.decodeOptionalInput(
        map['keyFormatVersions'],
        pulumi.decodeString,
      ),
      keyProviderSettings: pulumi.decodeOptionalObjectInput(
        map['keyProviderSettings'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsKeyProviderSettings
            .fromMap,
      ),
      manifestCompression: pulumi.decodeOptionalInput(
        map['manifestCompression'],
        pulumi.decodeString,
      ),
      manifestDurationFormat: pulumi.decodeOptionalInput(
        map['manifestDurationFormat'],
        pulumi.decodeString,
      ),
      minSegmentLength: pulumi.decodeOptionalInput(
        map['minSegmentLength'],
        pulumi.decodeInt,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      outputSelection: pulumi.decodeOptionalInput(
        map['outputSelection'],
        pulumi.decodeString,
      ),
      programDateTime: pulumi.decodeOptionalInput(
        map['programDateTime'],
        pulumi.decodeString,
      ),
      programDateTimeClock: pulumi.decodeOptionalInput(
        map['programDateTimeClock'],
        pulumi.decodeString,
      ),
      programDateTimePeriod: pulumi.decodeOptionalInput(
        map['programDateTimePeriod'],
        pulumi.decodeInt,
      ),
      redundantManifest: pulumi.decodeOptionalInput(
        map['redundantManifest'],
        pulumi.decodeString,
      ),
      segmentLength: pulumi.decodeOptionalInput(
        map['segmentLength'],
        pulumi.decodeInt,
      ),
      segmentsPerSubdirectory: pulumi.decodeOptionalInput(
        map['segmentsPerSubdirectory'],
        pulumi.decodeInt,
      ),
      streamInfResolution: pulumi.decodeOptionalInput(
        map['streamInfResolution'],
        pulumi.decodeString,
      ),
      timedMetadataId3Frame: pulumi.decodeOptionalInput(
        map['timedMetadataId3Frame'],
        pulumi.decodeString,
      ),
      timedMetadataId3Period: pulumi.decodeOptionalInput(
        map['timedMetadataId3Period'],
        pulumi.decodeInt,
      ),
      timestampDeltaMilliseconds: pulumi.decodeOptionalInput(
        map['timestampDeltaMilliseconds'],
        pulumi.decodeInt,
      ),
      tsFileMode: pulumi.decodeOptionalInput(
        map['tsFileMode'],
        pulumi.decodeString,
      ),
    );
  }
}
