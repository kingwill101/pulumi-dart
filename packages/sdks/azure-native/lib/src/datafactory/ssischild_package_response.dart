// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SSIS embedded child package.
class const SSISChildPackageResponse({
  /// Content for embedded child package. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> packageContent,

  /// Last modified date for embedded child package.
  final pulumi.Input<String?>? packageLastModifiedDate,

  /// Name for embedded child package.
  final pulumi.Input<String?>? packageName,

  /// Path for embedded child package. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> packagePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'packageContent': packageContent,
      'packageLastModifiedDate': ?packageLastModifiedDate,
      'packageName': ?packageName,
      'packagePath': packagePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      packageContent: pulumi.decodeInput(
        map['packageContent'],
        (value) => value,
      ),
      packageLastModifiedDate: pulumi.decodeOptionalInput(
        map['packageLastModifiedDate'],
        pulumi.decodeString,
      ),
      packageName: pulumi.decodeOptionalInput(
        map['packageName'],
        pulumi.decodeString,
      ),
      packagePath: pulumi.decodeInput(map['packagePath'], (value) => value),
    );
  }
}
