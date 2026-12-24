// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_ai_search_token_ai_search_token_args_doc}
/// The set of arguments for AiSearchToken.
/// {@endtemplate}
/// {@macro pulumi_index_ai_search_token_ai_search_token_args_doc}
class const AiSearchTokenArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<String> cfApiId,
  required final pulumi.Input<String> cfApiKey,
  final pulumi.Input<bool?>? legacy,
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'cfApiId': cfApiId,
      'cfApiKey': cfApiKey,
      'legacy': ?legacy,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      cfApiId: pulumi.decodeInput(map['cfApiId'], pulumi.decodeString),
      cfApiKey: pulumi.decodeInput(map['cfApiKey'], pulumi.decodeString),
      legacy: pulumi.decodeOptionalInput(map['legacy'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
