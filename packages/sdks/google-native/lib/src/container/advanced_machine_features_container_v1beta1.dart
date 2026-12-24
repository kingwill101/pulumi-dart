// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies options for controlling advanced machine features.
class const AdvancedMachineFeaturesContainerV1beta1({
  /// The number of threads per physical core. To disable simultaneous multithreading (SMT) set this to 1. If unset, the maximum number of threads supported per core by the underlying processor is assumed.
  final pulumi.Input<String?>? threadsPerCore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'threadsPerCore': ?threadsPerCore};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      threadsPerCore: pulumi.decodeOptionalInput(
        map['threadsPerCore'],
        pulumi.decodeString,
      ),
    );
  }
}
