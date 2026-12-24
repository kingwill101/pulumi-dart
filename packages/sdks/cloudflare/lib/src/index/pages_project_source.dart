// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pages_project_source_config.dart';

class const PagesProjectSource({
  required final pulumi.Input<PagesProjectSourceConfig> config,

  /// The source control management provider.
  /// Available values: "github", "gitlab".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            PagesProjectSourceConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        PagesProjectSourceConfig.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
