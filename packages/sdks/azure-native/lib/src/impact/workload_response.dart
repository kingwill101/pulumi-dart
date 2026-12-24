// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about the impacted workload
class const WorkloadResponse({
  /// the scenario for the workload
  final pulumi.Input<String?>? context,

  /// Tool used to interact with Azure. SDK, AzPortal, etc.., Other
  final pulumi.Input<String?>? toolset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'context': ?context, 'toolset': ?toolset};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeOptionalInput(map['context'], pulumi.decodeString),
      toolset: pulumi.decodeOptionalInput(map['toolset'], pulumi.decodeString),
    );
  }
}
