// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'k8s_scheduling_options_response.dart';

/// The kubernetes scheduling information.
class const K8sSchedulingResponse({
  /// The kubernetes scheduling options. It describes restrictions used to help Kubernetes select appropriate nodes to host the database service
  final pulumi.Input<K8sSchedulingOptionsResponse?>? default_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default':
          ?pulumi.Input.mapOptionalInputValue<
            K8sSchedulingOptionsResponse,
            Map<String, dynamic>
          >(default_, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeOptionalObjectInput(
        map['default'],
        K8sSchedulingOptionsResponse.fromMap,
      ),
    );
  }
}
