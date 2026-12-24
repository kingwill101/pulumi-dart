// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_email_security_trusted_domains_email_security_trusted_domains_args_doc}
/// The set of arguments for EmailSecurityTrustedDomains.
/// {@endtemplate}
/// {@macro pulumi_index_email_security_trusted_domains_email_security_trusted_domains_args_doc}
class const EmailSecurityTrustedDomainsArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,
  final pulumi.Input<String?>? comments,

  /// Select to prevent recently registered domains from triggering a Suspicious or Malicious disposition.
  required final pulumi.Input<bool> isRecent,

  /// Whether `pattern` is a regular expression instead of a literal domain.
  required final pulumi.Input<bool> isRegex,

  /// Select for partner or other approved domains that have similar spelling to your connected domains. Prevents listed domains from triggering a Spoof disposition.
  required final pulumi.Input<bool> isSimilarity,

  /// The domain pattern to trust, e.g. `example.com`.
  required final pulumi.Input<String> pattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'comments': ?comments,
      'isRecent': isRecent,
      'isRegex': isRegex,
      'isSimilarity': isSimilarity,
      'pattern': pattern,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      comments: pulumi.decodeOptionalInput(
        map['comments'],
        pulumi.decodeString,
      ),
      isRecent: pulumi.decodeInput(map['isRecent'], pulumi.decodeBool),
      isRegex: pulumi.decodeInput(map['isRegex'], pulumi.decodeBool),
      isSimilarity: pulumi.decodeInput(map['isSimilarity'], pulumi.decodeBool),
      pattern: pulumi.decodeInput(map['pattern'], pulumi.decodeString),
    );
  }
}
