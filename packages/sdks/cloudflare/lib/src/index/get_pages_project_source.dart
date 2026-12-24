// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pages_project_source_config.dart';

class const GetPagesProjectSource({
  required final pulumi.Input<GetPagesProjectSourceConfig> config,

  /// The source control management provider.
  /// Available values: "github", "gitlab".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            GetPagesProjectSourceConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        GetPagesProjectSourceConfig.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
