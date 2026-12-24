// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineSinkConfigFileNaming({
  /// The prefix to use in file name. i.e prefix-\n\n.parquet
  final pulumi.Input<String?>? prefix,

  /// Filename generation strategy.
  /// Available values: "serial", "uuid", "uuidV7", "ulid".
  final pulumi.Input<String?>? strategy,

  /// This will overwrite the default file suffix. i.e .parquet, use with caution
  final pulumi.Input<String?>? suffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prefix': ?prefix,
      'strategy': ?strategy,
      'suffix': ?suffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      strategy: pulumi.decodeOptionalInput(
        map['strategy'],
        pulumi.decodeString,
      ),
      suffix: pulumi.decodeOptionalInput(map['suffix'], pulumi.decodeString),
    );
  }
}
