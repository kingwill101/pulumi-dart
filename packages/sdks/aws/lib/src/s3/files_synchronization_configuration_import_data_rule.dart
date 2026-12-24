// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FilesSynchronizationConfigurationImportDataRule({
  /// S3 key prefix to apply this rule to. Use `""` for all objects.
  required final pulumi.Input<String> prefix,

  /// Maximum object size in bytes to import.
  required final pulumi.Input<int> sizeLessThan,

  /// Import trigger. Valid values: `ON_FILE_ACCESS`.
  required final pulumi.Input<String> trigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prefix': prefix,
      'sizeLessThan': sizeLessThan,
      'trigger': trigger,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      sizeLessThan: pulumi.decodeInput(map['sizeLessThan'], pulumi.decodeInt),
      trigger: pulumi.decodeInput(map['trigger'], pulumi.decodeString),
    );
  }
}
