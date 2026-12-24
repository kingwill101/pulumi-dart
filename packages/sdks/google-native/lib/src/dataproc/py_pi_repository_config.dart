// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for PyPi repository
class const PyPiRepositoryConfig({
  /// Optional. PyPi repository address
  final pulumi.Input<String?>? pypiRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pypiRepository': ?pypiRepository};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pypiRepository: pulumi.decodeOptionalInput(
        map['pypiRepository'],
        pulumi.decodeString,
      ),
    );
  }
}
