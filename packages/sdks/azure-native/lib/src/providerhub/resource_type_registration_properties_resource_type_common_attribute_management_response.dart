// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource type common attribute management.
class const ResourceTypeRegistrationPropertiesResourceTypeCommonAttributeManagementResponse({
  /// Common api versions merge mode.
  final pulumi.Input<String?>? commonApiVersionsMergeMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commonApiVersionsMergeMode': ?commonApiVersionsMergeMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commonApiVersionsMergeMode: pulumi.decodeOptionalInput(
        map['commonApiVersionsMergeMode'],
        pulumi.decodeString,
      ),
    );
  }
}
