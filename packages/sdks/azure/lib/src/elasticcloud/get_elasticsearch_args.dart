// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_elasticsearch_log.dart';

/// {@template pulumi_elasticcloud_get_elasticsearch_get_elasticsearch_args_doc}
/// Arguments for getElasticsearch.
/// {@endtemplate}
/// {@macro pulumi_elasticcloud_get_elasticsearch_get_elasticsearch_args_doc}
class const GetElasticsearchArgs({
  /// A `logs` block as defined below.
  final pulumi.Input<List<GetElasticsearchLog>?>? logs,

  /// The name of the Elasticsearch resource.
  required final pulumi.Input<String> name,

  /// The name of the resource group in which the Elasticsearch exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetElasticsearchLog>,
            List<Map<String, dynamic>>
          >(
            logs,
            (value) =>
                pulumi.Input.encodeList<
                  GetElasticsearchLog,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logs: pulumi.decodeOptionalInput(
        map['logs'],
        (value) => pulumi.decodeObjectList(value, GetElasticsearchLog.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
