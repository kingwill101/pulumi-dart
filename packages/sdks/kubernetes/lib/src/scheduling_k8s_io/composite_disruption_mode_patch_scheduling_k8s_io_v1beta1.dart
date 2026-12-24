// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// CompositeDisruptionMode defines how individual entities within a composite pod group can be disrupted. Exactly one mode must be set.
class const CompositeDisruptionModePatchSchedulingK8sIoV1beta1({
  /// all specifies that all children groups can only be disrupted together.
  final pulumi.Input<Map<String, dynamic>?>? all,

  /// single specifies that children groups can be disrupted independently from each other.
  final pulumi.Input<Map<String, dynamic>?>? single,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'all': ?all, 'single': ?single};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      all: pulumi.decodeOptionalInput(
        map['all'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      single: pulumi.decodeOptionalInput(
        map['single'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
