// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_gateway_pacfile_zero_trust_gateway_pacfile_args_doc}
/// The set of arguments for ZeroTrustGatewayPacfile.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_gateway_pacfile_zero_trust_gateway_pacfile_args_doc}
class const ZeroTrustGatewayPacfileArgs({
  /// Specify the Cloudflare account identifier.
  required final pulumi.Input<String> accountId,

  /// Actual contents of the PAC file
  required final pulumi.Input<String> contents,

  /// Detailed description of the PAC file.
  final pulumi.Input<String?>? description,

  /// Name of the PAC file.
  required final pulumi.Input<String> name,

  /// URL-friendly version of the PAC file name. If not provided, it will be auto-generated
  final pulumi.Input<String?>? slug,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'contents': contents,
      'description': ?description,
      'name': name,
      'slug': ?slug,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      contents: pulumi.decodeInput(map['contents'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      slug: pulumi.decodeOptionalInput(map['slug'], pulumi.decodeString),
    );
  }
}
