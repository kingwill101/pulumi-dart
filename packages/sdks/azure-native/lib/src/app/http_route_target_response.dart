// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Targets - Container App Names, Revision Names, Labels.
class const HttpRouteTargetResponse({
  /// Container App Name to route requests to
  required final pulumi.Input<String> containerApp,

  /// Label/Revision to route requests to
  final pulumi.Input<String?>? label,

  /// Revision to route requests to
  final pulumi.Input<String?>? revision,

  /// Weighted routing
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerApp': containerApp,
      'label': ?label,
      'revision': ?revision,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerApp: pulumi.decodeInput(
        map['containerApp'],
        pulumi.decodeString,
      ),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeString,
      ),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
