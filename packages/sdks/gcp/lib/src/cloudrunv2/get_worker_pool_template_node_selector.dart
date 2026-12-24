// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkerPoolTemplateNodeSelector({
  /// The GPU to attach to an instance. See https://cloud.google.com/run/docs/configuring/services/gpu for configuring GPU.
  required final pulumi.Input<String> accelerator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accelerator': accelerator};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerator: pulumi.decodeInput(map['accelerator'], pulumi.decodeString),
    );
  }
}
