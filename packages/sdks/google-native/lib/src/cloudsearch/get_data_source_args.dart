// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudsearch_v1_get_data_source_args_doc}
/// Arguments for getDataSource.
/// {@endtemplate}
/// {@macro pulumi_cloudsearch_v1_get_data_source_args_doc}
class const GetDataSourceArgs({
  required final pulumi.Input<String> datasourceId,
  final pulumi.Input<bool?>? debugOptionsEnableDebugging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasourceId': datasourceId,
      'debugOptionsEnableDebugging': ?debugOptionsEnableDebugging,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasourceId: pulumi.decodeInput(
        map['datasourceId'],
        pulumi.decodeString,
      ),
      debugOptionsEnableDebugging: pulumi.decodeOptionalInput(
        map['debugOptionsEnableDebugging'],
        pulumi.decodeBool,
      ),
    );
  }
}
