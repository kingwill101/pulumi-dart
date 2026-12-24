// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobTemplateConfigManifest({
  /// The name of the generated file. The default is `manifest`.
  final pulumi.Input<String?>? fileName,

  /// List of user supplied MuxStream.key values that should appear in this manifest.
  final pulumi.Input<List<String>?>? muxStreams,

  /// Type of the manifest.
  /// Possible values are: `MANIFEST_TYPE_UNSPECIFIED`, `HLS`, `DASH`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileName': ?fileName,
      'muxStreams': ?muxStreams,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileName: pulumi.decodeOptionalInput(
        map['fileName'],
        pulumi.decodeString,
      ),
      muxStreams: pulumi.decodeOptionalInput(
        map['muxStreams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
