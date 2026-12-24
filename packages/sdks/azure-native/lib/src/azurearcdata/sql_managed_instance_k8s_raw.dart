// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_managed_instance_k8s_spec.dart';

/// The raw kubernetes information.
class const SqlManagedInstanceK8sRaw({
  /// The kubernetes spec information.
  final pulumi.Input<SqlManagedInstanceK8sSpec?>? spec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'spec':
          ?pulumi.Input.mapOptionalInputValue<
            SqlManagedInstanceK8sSpec,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      spec: pulumi.decodeOptionalObjectInput(
        map['spec'],
        SqlManagedInstanceK8sSpec.fromMap,
      ),
    );
  }
}
