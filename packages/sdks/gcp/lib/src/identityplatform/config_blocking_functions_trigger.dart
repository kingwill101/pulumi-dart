// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigBlockingFunctionsTrigger({
  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> eventType,

  /// HTTP URI trigger for the Cloud Function.
  required final pulumi.Input<String> functionUri,

  /// (Output)
  /// When the trigger was changed.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventType': eventType,
      'functionUri': functionUri,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventType: pulumi.decodeInput(map['eventType'], pulumi.decodeString),
      functionUri: pulumi.decodeInput(map['functionUri'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
