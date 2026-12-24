// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'custom.dart';

/// {@template pulumi_index_component_refs_args_doc}
/// Arguments for Component.refs.
/// {@endtemplate}
/// {@macro pulumi_index_component_refs_args_doc}
class const ComponentRefsArgs({
  required final pulumi.Input<Custom> resource,
  required final pulumi.Input<List<Custom>> resourceList,
  required final pulumi.Input<Map<String, Custom>> resourceMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resource': resource,
      'resourceList': resourceList,
      'resourceMap': resourceMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resource: pulumi.decodeInput(map['resource'], (value) => value as Custom),
      resourceList: pulumi.decodeInput(map['resourceList'], (value) => pulumi.decodeList(value, (value) => value as Custom)),
      resourceMap: pulumi.decodeInput(map['resourceMap'], (value) => pulumi.decodeMap(value, (value) => value as Custom)),
    );
  }
}
