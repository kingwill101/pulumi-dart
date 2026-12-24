// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPipelineSinksResultConfigFileNaming({
  /// The prefix to use in file name. i.e prefix-\n\n.parquet
  required final pulumi.Input<String> prefix,

  /// Filename generation strategy.
  /// Available values: "serial", "uuid", "uuidV7", "ulid".
  required final pulumi.Input<String> strategy,

  /// This will overwrite the default file suffix. i.e .parquet, use with caution
  required final pulumi.Input<String> suffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prefix': prefix,
      'strategy': strategy,
      'suffix': suffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      strategy: pulumi.decodeInput(map['strategy'], pulumi.decodeString),
      suffix: pulumi.decodeInput(map['suffix'], pulumi.decodeString),
    );
  }
}
