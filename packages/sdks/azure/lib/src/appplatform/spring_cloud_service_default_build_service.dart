// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudServiceDefaultBuildService({
  /// Specifies the name of the container registry used in the default build service.
  final pulumi.Input<String?>? containerRegistryName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'containerRegistryName': ?containerRegistryName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerRegistryName: pulumi.decodeOptionalInput(
        map['containerRegistryName'],
        pulumi.decodeString,
      ),
    );
  }
}
