// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetHubContentHubContentDependency({
  /// Hub content dependency copy path.
  required final pulumi.Input<String> dependencyCopyPath,

  /// Hub content dependency origin path.
  required final pulumi.Input<String> dependencyOriginPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dependencyCopyPath': dependencyCopyPath,
      'dependencyOriginPath': dependencyOriginPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dependencyCopyPath: pulumi.decodeInput(
        map['dependencyCopyPath'],
        pulumi.decodeString,
      ),
      dependencyOriginPath: pulumi.decodeInput(
        map['dependencyOriginPath'],
        pulumi.decodeString,
      ),
    );
  }
}
