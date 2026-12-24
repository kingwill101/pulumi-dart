// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies options for controlling advanced machine features.
class const AdvancedMachineFeaturesResponseContainerV1beta1({
  /// The number of threads per physical core. To disable simultaneous multithreading (SMT) set this to 1. If unset, the maximum number of threads supported per core by the underlying processor is assumed.
  required final pulumi.Input<String> threadsPerCore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'threadsPerCore': threadsPerCore};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      threadsPerCore: pulumi.decodeInput(
        map['threadsPerCore'],
        pulumi.decodeString,
      ),
    );
  }
}
