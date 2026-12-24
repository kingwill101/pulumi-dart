// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BatchOperationsJobPutObjectHold({
  /// set/unset to update event based hold for objects.
  final pulumi.Input<String?>? eventBasedHold,

  /// set/unset to update temporary based hold for objects.
  final pulumi.Input<String?>? temporaryHold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventBasedHold': ?eventBasedHold,
      'temporaryHold': ?temporaryHold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventBasedHold: pulumi.decodeOptionalInput(
        map['eventBasedHold'],
        pulumi.decodeString,
      ),
      temporaryHold: pulumi.decodeOptionalInput(
        map['temporaryHold'],
        pulumi.decodeString,
      ),
    );
  }
}
