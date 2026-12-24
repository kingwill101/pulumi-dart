// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'associated_identity.dart';

/// Drill monitoring properties.
class const MonitoringPropertiesOfDrill({
  /// Identity to use for Drill monitoring operations.
  final pulumi.Input<AssociatedIdentity?>? identity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AssociatedIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AssociatedIdentity.fromMap,
      ),
    );
  }
}
