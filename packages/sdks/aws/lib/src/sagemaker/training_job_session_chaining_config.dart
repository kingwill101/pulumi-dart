// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrainingJobSessionChainingConfig({
  /// Whether to enable session tag chaining for the training job.
  final pulumi.Input<bool?>? enableSessionTagChaining,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableSessionTagChaining': ?enableSessionTagChaining,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableSessionTagChaining: pulumi.decodeOptionalInput(
        map['enableSessionTagChaining'],
        pulumi.decodeBool,
      ),
    );
  }
}
