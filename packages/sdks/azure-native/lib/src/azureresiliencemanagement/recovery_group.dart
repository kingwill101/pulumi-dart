// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recovery_group_properties.dart';

/// Represents a recovery orchestration group resource in the Azure Resilience Management provider namespace.
class const RecoveryGroup({
  /// The resource-specific properties for this resource.
  final pulumi.Input<RecoveryGroupProperties?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            RecoveryGroupProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        RecoveryGroupProperties.fromMap,
      ),
    );
  }
}
