// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A policy for scheduling replications.
class const SchedulePolicyResponseVmmigrationV1alpha1({
  /// The idle duration between replication stages.
  required final pulumi.Input<String> idleDuration,

  /// A flag to indicate whether to skip OS adaptation during the replication sync. OS adaptation is a process where the VM's operating system undergoes changes and adaptations to fully function on Compute Engine.
  required final pulumi.Input<bool> skipOsAdaptation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idleDuration': idleDuration,
      'skipOsAdaptation': skipOsAdaptation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idleDuration: pulumi.decodeInput(
        map['idleDuration'],
        pulumi.decodeString,
      ),
      skipOsAdaptation: pulumi.decodeInput(
        map['skipOsAdaptation'],
        pulumi.decodeBool,
      ),
    );
  }
}
