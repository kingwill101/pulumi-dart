// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// HttpFilterConfiguration supplies additional contextual settings for networkservices.HttpFilter resources enabled by Traffic Director.
class const HttpFilterConfigResponseComputeBeta({
  /// The configuration needed to enable the networkservices.HttpFilter resource. The configuration must be YAML formatted and only contain fields defined in the protobuf identified in configTypeUrl
  required final pulumi.Input<String> config,

  /// The fully qualified versioned proto3 type url of the protobuf that the filter expects for its contextual settings, for example: type.googleapis.com/google.protobuf.Struct
  required final pulumi.Input<String> configTypeUrl,

  /// Name of the networkservices.HttpFilter resource this configuration belongs to. This name must be known to the xDS client. Example: envoy.wasm
  required final pulumi.Input<String> filterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config': config,
      'configTypeUrl': configTypeUrl,
      'filterName': filterName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeInput(map['config'], pulumi.decodeString),
      configTypeUrl: pulumi.decodeInput(
        map['configTypeUrl'],
        pulumi.decodeString,
      ),
      filterName: pulumi.decodeInput(map['filterName'], pulumi.decodeString),
    );
  }
}
