// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_security_txt_get_security_txt_args_doc}
/// Arguments for getSecurityTxt.
/// {@endtemplate}
/// {@macro pulumi_index_get_security_txt_get_security_txt_args_doc}
class GetSecurityTxtArgs {
  /// Identifier.
  final pulumi.Input<String> zoneId;

  /// Creates a new [GetSecurityTxtArgs].
  /// [zoneId] Identifier.
  const GetSecurityTxtArgs({
    required this.zoneId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'zoneId': zoneId,
    };
  }

  factory GetSecurityTxtArgs.fromMap(Map<String, dynamic> map) {
    return GetSecurityTxtArgs(
      zoneId: pulumi.Input.fromValue(map['zoneId'] as String),
    );
  }
}
