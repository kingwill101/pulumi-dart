// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_config_label.dart';

/// {@template pulumi_index_service_config_service_config_args_doc}
/// The set of arguments for ServiceConfig.
/// {@endtemplate}
/// {@macro pulumi_index_service_config_service_config_args_doc}
class const ServiceConfigArgs({
  /// Base64-url-safe-encoded config data
  final pulumi.Input<String?>? data,

  /// Raw (plain text) config data
  final pulumi.Input<String?>? dataRaw,

  /// User-defined key/value metadata
  final pulumi.Input<List<ServiceConfigLabel>?>? labels,

  /// User-defined name of the config
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': ?data,
      'dataRaw': ?dataRaw,
      'labels':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceConfigLabel>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceConfigLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
      dataRaw: pulumi.decodeOptionalInput(map['dataRaw'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeObjectList(value, ServiceConfigLabel.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
