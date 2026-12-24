// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed application locking policy.
class const ApplicationPackageLockingPolicyDefinitionResponse({
  /// The deny assignment excluded actions.
  final pulumi.Input<List<String>?>? allowedActions,

  /// The deny assignment excluded data actions.
  final pulumi.Input<List<String>?>? allowedDataActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedActions': ?allowedActions,
      'allowedDataActions': ?allowedDataActions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedActions: pulumi.decodeOptionalInput(
        map['allowedActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedDataActions: pulumi.decodeOptionalInput(
        map['allowedDataActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
