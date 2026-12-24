// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the location at which a package was found.
class const GrafeasV1FileLocationResponse({
  /// For jars that are contained inside .war files, this filepath can indicate the path to war file combined with the path to jar file.
  required final pulumi.Input<String> filePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filePath': filePath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filePath: pulumi.decodeInput(map['filePath'], pulumi.decodeString),
    );
  }
}
