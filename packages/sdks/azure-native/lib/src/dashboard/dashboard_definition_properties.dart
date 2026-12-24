import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties specific to the dashboard definition.
class const DashboardDefinitionProperties({
  /// The dashboard definition data in JSON format.
  final pulumi.Input<String?>? serializedData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serializedData': ?serializedData};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serializedData: pulumi.decodeOptionalInput(
        map['serializedData'],
        pulumi.decodeString,
      ),
    );
  }
}
