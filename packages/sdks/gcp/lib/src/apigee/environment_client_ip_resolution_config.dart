// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_client_ip_resolution_config_header_index_algorithm.dart';

class const EnvironmentClientIpResolutionConfig({
  /// Resolves the client ip based on a custom header.
  /// Structure is documented below.
  final pulumi.Input<EnvironmentClientIpResolutionConfigHeaderIndexAlgorithm?>?
  headerIndexAlgorithm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerIndexAlgorithm':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentClientIpResolutionConfigHeaderIndexAlgorithm,
            Map<String, dynamic>
          >(headerIndexAlgorithm, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerIndexAlgorithm: pulumi.decodeOptionalObjectInput(
        map['headerIndexAlgorithm'],
        EnvironmentClientIpResolutionConfigHeaderIndexAlgorithm.fromMap,
      ),
    );
  }
}
