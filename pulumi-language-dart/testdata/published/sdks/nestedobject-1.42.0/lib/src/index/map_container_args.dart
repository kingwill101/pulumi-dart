// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_map_container_args_doc}
/// The set of arguments for MapContainer.
/// {@endtemplate}
/// {@macro pulumi_index_map_container_args_doc}
class const MapContainerArgs({
  required final pulumi.Input<Map<String, String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tags': tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tags: pulumi.decodeInput(map['tags'], (value) => pulumi.decodeMap(value, pulumi.decodeString)),
    );
  }
}
