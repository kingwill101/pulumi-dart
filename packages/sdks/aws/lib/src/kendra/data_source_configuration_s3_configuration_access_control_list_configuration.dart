// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceConfigurationS3ConfigurationAccessControlListConfiguration({
  /// Path to the AWS S3 bucket that contains the ACL files.
  final pulumi.Input<String?>? keyPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyPath': ?keyPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyPath: pulumi.decodeOptionalInput(map['keyPath'], pulumi.decodeString),
    );
  }
}
