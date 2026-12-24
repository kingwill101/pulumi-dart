// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dash_config.dart';
import 'manifest_type.dart';

/// Manifest configuration.
class const Manifest({
  /// `DASH` manifest configuration.
  final pulumi.Input<DashConfig?>? dash,

  /// The name of the generated file. The default is `manifest` with the extension suffix corresponding to the Manifest.type.
  final pulumi.Input<String?>? fileName,

  /// List of user supplied MuxStream.key values that should appear in this manifest. When Manifest.type is `HLS`, a media manifest with name MuxStream.key and `.m3u8` extension is generated for each element in this list.
  required final pulumi.Input<List<String>> muxStreams,

  /// Type of the manifest.
  required final pulumi.Input<ManifestType> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dash':
          ?pulumi.Input.mapOptionalInputValue<DashConfig, Map<String, dynamic>>(
            dash,
            (value) => value.toMap(),
          ),
      'fileName': ?fileName,
      'muxStreams': muxStreams,
      'type': pulumi.Input.mapInputValue<ManifestType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dash: pulumi.decodeOptionalObjectInput(map['dash'], DashConfig.fromMap),
      fileName: pulumi.decodeOptionalInput(
        map['fileName'],
        pulumi.decodeString,
      ),
      muxStreams: pulumi.decodeInput(
        map['muxStreams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeEnumInput(map['type'], ManifestType.fromValue),
    );
  }
}
