// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering EmailSecurityTrustedDomains resources.
class const EmailSecurityTrustedDomainsState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? comments,
  final pulumi.Input<String?>? createdAt,

  /// Select to prevent recently registered domains from triggering a Suspicious or Malicious disposition.
  final pulumi.Input<bool?>? isRecent,

  /// Whether `pattern` is a regular expression instead of a literal domain.
  final pulumi.Input<bool?>? isRegex,

  /// Select for partner or other approved domains that have similar spelling to your connected domains. Prevents listed domains from triggering a Spoof disposition.
  final pulumi.Input<bool?>? isSimilarity,

  /// Deprecated, use `modifiedAt` instead. End of life: November 1, 2026.
  final pulumi.Input<String?>? lastModified,
  final pulumi.Input<String?>? modifiedAt,

  /// The domain pattern to trust, e.g. `example.com`.
  final pulumi.Input<String?>? pattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'comments': ?comments,
      'createdAt': ?createdAt,
      'isRecent': ?isRecent,
      'isRegex': ?isRegex,
      'isSimilarity': ?isSimilarity,
      'lastModified': ?lastModified,
      'modifiedAt': ?modifiedAt,
      'pattern': ?pattern,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      comments: pulumi.decodeOptionalInput(
        map['comments'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      isRecent: pulumi.decodeOptionalInput(map['isRecent'], pulumi.decodeBool),
      isRegex: pulumi.decodeOptionalInput(map['isRegex'], pulumi.decodeBool),
      isSimilarity: pulumi.decodeOptionalInput(
        map['isSimilarity'],
        pulumi.decodeBool,
      ),
      lastModified: pulumi.decodeOptionalInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeOptionalInput(
        map['modifiedAt'],
        pulumi.decodeString,
      ),
      pattern: pulumi.decodeOptionalInput(map['pattern'], pulumi.decodeString),
    );
  }
}
