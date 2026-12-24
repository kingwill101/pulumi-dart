// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountSASServices({
  /// Should permission be granted to `blob` services within this storage account?
  required final pulumi.Input<bool> blob,

  /// Should permission be granted to `file` services within this storage account?
  required final pulumi.Input<bool> file,

  /// Should permission be granted to `queue` services within this storage account?
  required final pulumi.Input<bool> queue,

  /// Should permission be granted to `table` services within this storage account?
  required final pulumi.Input<bool> table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blob': blob,
      'file': file,
      'queue': queue,
      'table': table,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blob: pulumi.decodeInput(map['blob'], pulumi.decodeBool),
      file: pulumi.decodeInput(map['file'], pulumi.decodeBool),
      queue: pulumi.decodeInput(map['queue'], pulumi.decodeBool),
      table: pulumi.decodeInput(map['table'], pulumi.decodeBool),
    );
  }
}
