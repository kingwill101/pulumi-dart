// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datadog_host_metadata_response.dart';

class const DatadogHostResponse({
  /// The aliases for the host installed via the Datadog agent.
  final pulumi.Input<List<String>?>? aliases,

  /// The Datadog integrations reporting metrics for the host.
  final pulumi.Input<List<String>?>? apps,
  final pulumi.Input<DatadogHostMetadataResponse?>? meta,

  /// The name of the host.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliases': ?aliases,
      'apps': ?apps,
      'meta':
          ?pulumi.Input.mapOptionalInputValue<
            DatadogHostMetadataResponse,
            Map<String, dynamic>
          >(meta, (value) => value.toMap()),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliases: pulumi.decodeOptionalInput(
        map['aliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      apps: pulumi.decodeOptionalInput(
        map['apps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      meta: pulumi.decodeOptionalObjectInput(
        map['meta'],
        DatadogHostMetadataResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
