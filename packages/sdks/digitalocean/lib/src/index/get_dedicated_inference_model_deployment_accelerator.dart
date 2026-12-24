// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDedicatedInferenceModelDeploymentAccelerator({
  /// The slug identifier for the GPU accelerator type.
  required final pulumi.Input<String> acceleratorSlug,

  /// The number of accelerator units allocated.
  required final pulumi.Input<int> scale,

  /// The accelerator type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorSlug': acceleratorSlug,
      'scale': scale,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorSlug: pulumi.decodeInput(
        map['acceleratorSlug'],
        pulumi.decodeString,
      ),
      scale: pulumi.decodeInput(map['scale'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
