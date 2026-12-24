// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_domainregistration_list_top_level_domain_agreements_args_doc}
/// Arguments for listTopLevelDomainAgreements.
/// {@endtemplate}
/// {@macro pulumi_domainregistration_list_top_level_domain_agreements_args_doc}
class const ListTopLevelDomainAgreementsArgs({
  /// If &lt;code&gt;true&lt;/code&gt;, then the list of agreements will include agreements for domain transfer as well; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? forTransfer,

  /// If &lt;code&gt;true&lt;/code&gt;, then the list of agreements will include agreements for domain privacy as well; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? includePrivacy,

  /// Name of the top-level domain.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forTransfer': ?forTransfer,
      'includePrivacy': ?includePrivacy,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forTransfer: pulumi.decodeOptionalInput(
        map['forTransfer'],
        pulumi.decodeBool,
      ),
      includePrivacy: pulumi.decodeOptionalInput(
        map['includePrivacy'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
