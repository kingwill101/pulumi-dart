// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiModelDevelopmentClusterRuntimeTrainingServiceServiceStatus({
  /// (Output)
  /// Human-readable detail about the current state.
  final pulumi.Input<String?>? detail,

  /// (Output)
  /// Endpoints clients use to connect to the running service.
  final pulumi.Input<Map<String, String>?>? endpoints,

  /// (Output)
  /// The current state of the XManager instance.
  /// Possible values:
  /// PROVISIONING
  /// RUNNING
  /// DELETING
  /// ERROR
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detail': ?detail,
      'endpoints': ?endpoints,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detail: pulumi.decodeOptionalInput(map['detail'], pulumi.decodeString),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
