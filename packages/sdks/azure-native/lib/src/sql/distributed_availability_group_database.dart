import 'package:pulumi/pulumi.dart' as pulumi;

/// Database specific information
class const DistributedAvailabilityGroupDatabase({
  /// The name of the database in link
  final pulumi.Input<String?>? databaseName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'databaseName': ?databaseName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
    );
  }
}
