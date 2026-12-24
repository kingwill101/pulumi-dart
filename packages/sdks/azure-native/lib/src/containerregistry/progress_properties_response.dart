import 'package:pulumi/pulumi.dart' as pulumi;

class const ProgressPropertiesResponse({
  /// The percentage complete of the copy operation.
  final pulumi.Input<String?>? percentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'percentage': ?percentage};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percentage: pulumi.decodeOptionalInput(
        map['percentage'],
        pulumi.decodeString,
      ),
    );
  }
}
