// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_idna_idna_args_doc}
/// Arguments for idna.
/// {@endtemplate}
/// {@macro pulumi_index_idna_idna_args_doc}
class const IdnaArgs({
  /// Domain to convert.
  required final pulumi.Input<String> domain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domain': domain};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(domain: pulumi.decodeInput(map['domain'], pulumi.decodeString));
  }
}
