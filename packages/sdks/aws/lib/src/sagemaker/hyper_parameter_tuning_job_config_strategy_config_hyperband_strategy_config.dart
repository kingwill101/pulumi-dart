// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HyperParameterTuningJobConfigStrategyConfigHyperbandStrategyConfig({
  /// Upper bound for resource allocation.
  final pulumi.Input<int?>? maxResource,

  /// Lower bound for resource allocation.
  final pulumi.Input<int?>? minResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxResource': ?maxResource,
      'minResource': ?minResource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxResource: pulumi.decodeOptionalInput(
        map['maxResource'],
        pulumi.decodeInt,
      ),
      minResource: pulumi.decodeOptionalInput(
        map['minResource'],
        pulumi.decodeInt,
      ),
    );
  }
}
