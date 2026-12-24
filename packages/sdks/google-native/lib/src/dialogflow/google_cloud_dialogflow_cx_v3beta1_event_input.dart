import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the event to trigger.
class const GoogleCloudDialogflowCxV3beta1EventInput({
  /// Name of the event.
  final pulumi.Input<String?>? event,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'event': ?event};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      event: pulumi.decodeOptionalInput(map['event'], pulumi.decodeString),
    );
  }
}
