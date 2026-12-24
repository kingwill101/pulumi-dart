// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_queued_resource_tpu_node_spec.dart';

class const V2QueuedResourceTpu({
  /// The TPU node(s) being requested.
  /// Structure is documented below.
  final pulumi.Input<List<V2QueuedResourceTpuNodeSpec>?>? nodeSpecs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeSpecs':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2QueuedResourceTpuNodeSpec>,
            List<Map<String, dynamic>>
          >(
            nodeSpecs,
            (value) =>
                pulumi.Input.encodeList<
                  V2QueuedResourceTpuNodeSpec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeSpecs: pulumi.decodeOptionalInput(
        map['nodeSpecs'],
        (value) =>
            pulumi.decodeObjectList(value, V2QueuedResourceTpuNodeSpec.fromMap),
      ),
    );
  }
}
