// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The template deployment options.
class const ResourceProviderManifestPropertiesTemplateDeploymentOptions({
  /// The preflight options.
  final pulumi.Input<List<dynamic>?>? preflightOptions,

  /// Whether preflight is supported.
  final pulumi.Input<bool?>? preflightSupported,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preflightOptions': ?preflightOptions,
      'preflightSupported': ?preflightSupported,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preflightOptions: pulumi.decodeOptionalInput(
        map['preflightOptions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      preflightSupported: pulumi.decodeOptionalInput(
        map['preflightSupported'],
        pulumi.decodeBool,
      ),
    );
  }
}
